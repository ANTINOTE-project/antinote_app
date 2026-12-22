package fr.antinote.antinote_app.session

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.ServiceConnection
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.Message
import android.os.Messenger
import android.os.RemoteException
import android.util.Log
import fr.antinote.antinote_app.App
import fr.antinote.antinote_app.pigeon_posts.NativeSessionManager
import fr.antinote.antinote_app.pigeon_posts.PollingManagerRegistrar
import fr.antinote.antinote_app.pigeon_posts.PollingState
import fr.antinote.antinote_app.pigeon_posts.ScheduledTask
import io.flutter.embedding.engine.FlutterEngine
import kotlinx.coroutines.CompletableDeferred
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.launch
import kotlinx.coroutines.runBlocking

class SessionManager(val context: Context, private val engine: FlutterEngine) :
    NativeSessionManager, ServiceConnection {
    init {
        doBindService()
    }

    private val scope = CoroutineScope(Dispatchers.IO + SupervisorJob())

    private var isBound = false
    private var mService: Messenger? = null
    private var clientId: Long? = null
    private var nextClientTaskId = 0L
    var currentAccountUids: List<String> = listOf()
    private val schedulingTasks: MutableMap<Long, CompletableDeferred<ScheduledTask>> =
        mutableMapOf()
    private val finishingTasks: MutableMap<Long, CompletableDeferred<Long?>> = mutableMapOf()
    private val updatingSessions: MutableMap<Long, CompletableDeferred<Long>> = mutableMapOf()
    private val gettingPollingState: MutableMap<String, MutableList<CompletableDeferred<PollingState>>> =
        mutableMapOf()

    private val messenger = Messenger(IncomingHandler(this))
    private val flutterApi get() = PollingManagerRegistrar().getInstance(engine)

    var clientRegistered = CompletableDeferred<Unit>()

    internal class IncomingHandler(val manager: SessionManager) :
        Handler(Looper.myLooper() ?: Looper.getMainLooper()) {
        override fun handleMessage(msg: Message) {
            runBlocking {
                when (msg.what) {
                    MSG_REGISTER_CLIENT -> {
                        manager.clientId = msg.data.getLong("client_id")
                        if (manager.clientRegistered.isActive) {
                            manager.clientRegistered.complete(Unit)
                        }
                    }

                    MSG_UNREGISTER_CLIENT -> {
                        manager.clientId = null
                        manager.clientRegistered = CompletableDeferred()
                    }

                    MSG_SCHEDULE_TASK -> {
                        val session = msg.data.getByteArray("session")
                        val sessionVersion = msg.data.getLong("session_version")
                        val clientTaskId = msg.data.getLong("client_task_id")
                        val taskId = msg.data.getLong("task_id")

                        if (!manager.schedulingTasks.containsKey(clientTaskId)) {
                            Log.w(
                                TAG, "Received schedule confirmation for a task we did not " +
                                        "await."
                            )
                            return@runBlocking
                        }

                        manager.schedulingTasks.remove(clientTaskId)!!.complete(
                            ScheduledTask(
                                session = session,
                                sessionVersion = sessionVersion,
                                taskId = taskId
                            )
                        )
                    }

                    MSG_FINISH_TASK -> {
                        val taskId = msg.data.getLong("task_id")
                        val newSessionVersion = msg.data.getLong("new_session_version")

                        if (!manager.finishingTasks.containsKey(taskId)) {
                            Log.w(
                                TAG, "Received finish confirmation for a task we did not " +
                                        "await."
                            )
                            return@runBlocking
                        }

                        manager.finishingTasks.remove(taskId)!!.complete(
                            newSessionVersion
                        )
                    }

                    MSG_UPDATE_SESSION -> {
                        val clientTaskId = msg.data.getLong("client_task_id")
                        val newSessionVersion = msg.data.getLong("new_session_version")

                        if (!manager.updatingSessions.containsKey(clientTaskId)) {
                            Log.w(
                                TAG, "Received update confirmation for a task we did not " +
                                        "await."
                            )
                            return@runBlocking
                        }

                        manager.updatingSessions.remove(clientTaskId)!!.complete(
                            newSessionVersion
                        )
                    }

                    MSG_POLLING_UPDATED -> {
                        val accountUid = msg.data.getString("account")
                        val pollingState = msg.data.getInt("polling_state")
                        val serverSignature = msg.data.getString("server_signature")

                        manager.scope.launch {
                            manager.flutterApi?.pollingUpdated(
                                accountUid!!,
                                PollingState.ofRaw(pollingState)!!
                            )

                            if (serverSignature != null) {
                                manager.flutterApi?.serverSignatureChanged(
                                    accountUid!!,
                                    serverSignature
                                )
                            }
                        }
                    }

                    MSG_GET_POLLING_STATE -> {
                        val state = PollingState.ofRaw(msg.data.getInt("state"))!!
                        val accountId = msg.data.getString("account")!!

                        if (manager.gettingPollingState[accountId].isNullOrEmpty()) {
                            Log.w(
                                TAG,
                                "Received polling state fetching results but did not await any..."
                            )
                            return@runBlocking
                        }

                        while (manager.gettingPollingState[accountId]!!.isNotEmpty()) {
                            manager.gettingPollingState[accountId]!!.removeAt(0).complete(state)
                        }
                    }

                    MSG_UPDATE_POLLING_STATE -> {
                        val successful = msg.data.getBoolean("successful")

                        if (!successful) {
                            Log.w(TAG, "Invalid polling state update.")
                        }
                    }

                    MSG_ASK_TO_TAKE_POLLING -> {
                        val confirmed = msg.data.getBoolean("confirmed")
                        val accountId = msg.data.getString("account")!!

                        if (confirmed) {
                            manager.scope.launch {
                                try {
                                    manager.flutterApi?.startPolling(accountId)
                                } catch (e: Throwable) {
                                    Log.e(
                                        TAG,
                                        "Couldn't start polling for account $accountId",
                                        e,
                                    )
                                }
                            }
                        } else {
                            manager.scope.launch {
                                val agree: Boolean = try {
                                    manager.flutterApi?.askToTakePolling(accountId) ?: false
                                } catch (e: Throwable) {
                                    Log.e(TAG, "Couldn't ask to take polling for account $accountId", e)

                                    false
                                }

                                val res = obtainMessage(MSG_ASK_TO_TAKE_POLLING)
                                res.data.putLong("client_id", manager.clientId!!)
                                res.data.putString("account", accountId)
                                res.data.putBoolean("agree", agree)
                                res.replyTo = manager.messenger

                                try {
                                    manager.mService?.send(res)
                                } catch (_: RemoteException) {
                                }
                            }
                        }
                    }

                    else -> super.handleMessage(msg)
                }
            }
        }
    }

    override fun onServiceConnected(
        name: ComponentName?,
        service: IBinder?
    ) {
        mService = Messenger(service!!)

        val app = context.applicationContext as App

        scope.launch {
            try {
                val msg = Message.obtain(null, MSG_REGISTER_CLIENT)
                msg.data.putStringArray("accounts", currentAccountUids.toTypedArray())
                msg.data.putStringArray(
                    "alive_accounts",
                    app.accountStore.data.first().accountsList.map { it.uid }.toTypedArray()
                )
                msg.replyTo = this@SessionManager.messenger
                mService?.send(msg)
            } catch (_: RemoteException) {
            }
        }
    }

    override fun onServiceDisconnected(name: ComponentName?) {
        mService = null
        clientId = null
        if (!clientRegistered.isActive) {
            clientRegistered = CompletableDeferred()
        }

        val e = RemoteException("Got disconnected from service before we got a response.")

        for (entry in finishingTasks.values + updatingSessions.values) {
            entry.completeExceptionally(e)
        }
        for (entry in schedulingTasks.values) {
            entry.completeExceptionally(e)
        }

        finishingTasks.clear()
        updatingSessions.clear()
        schedulingTasks.clear()
    }


    fun doBindService() {
        context.bindService(
            Intent(context, SessionManagementService::class.java),
            this,
            Context.BIND_AUTO_CREATE
        )
        isBound = true
    }

    fun doUnbindService() {
        if (isBound) {
            if (mService != null && clientId != null) {
                try {
                    val msg = Message.obtain(null, MSG_UNREGISTER_CLIENT)
                    msg.data.putLong("client_id", clientId!!)
                    msg.replyTo = this@SessionManager.messenger

                    mService?.send(msg)
                } catch (_: RemoteException) {
                }
            }

            context.unbindService(this)
        }
    }


    override fun setCurrentAccountsListener(accountUid: List<String>) {
        currentAccountUids = accountUid
        if (!isBound || clientRegistered.isActive) {
            doBindService()
        } else {
            val msg = Message.obtain(null, MSG_EDIT_CLIENT)
            msg.data.putLong("client_id", clientId!!)
            msg.data.putStringArray("accounts", accountUid.toTypedArray())

            msg.replyTo = this@SessionManager.messenger

            try {
                mService?.send(msg)
            } catch (_: RemoteException) {
            }
        }
    }

    override suspend fun scheduleTask(
        accountUid: String,
        channels: List<String>,
        lastSessionVersion: Long?,
        debugLabel: String?
    ): ScheduledTask {
        if (!isBound) doBindService()

        if (clientRegistered.isActive) {
            clientRegistered.await()
        }

        val clientTaskId = nextClientTaskId++
        val msg = Message.obtain(null, MSG_SCHEDULE_TASK)

        msg.data.putString("account", accountUid)
        msg.data.putStringArray("channels", channels.toTypedArray())
        if (lastSessionVersion != null) {
            msg.data.putLong("last_session_version", lastSessionVersion)
        }
        msg.data.putLong("client_id", clientId!!)
        msg.data.putLong("client_task_id", clientTaskId)

        if (debugLabel != null) {
            msg.data.putString("debug_label", debugLabel)
        }

        msg.replyTo = this@SessionManager.messenger

        val completable = CompletableDeferred<ScheduledTask>()
        schedulingTasks[clientTaskId] = completable

        try {
            mService?.send(msg)
            return completable.await()
        } catch (e: RemoteException) {
            schedulingTasks.remove(clientTaskId)
            throw e
        }
    }

    override suspend fun finishTask(
        accountUid: String,
        taskId: Long,
        newSession: ByteArray?
    ): Long? {
        if (!isBound) doBindService()

        val msg = Message.obtain(null, MSG_FINISH_TASK)
        msg.data.putString("account", accountUid)
        msg.data.putLong("task_id", taskId)
        if (newSession != null) {
            msg.data.putByteArray("new_session", newSession)
        }

        msg.replyTo = this@SessionManager.messenger

        val completable = CompletableDeferred<Long?>()
        finishingTasks[taskId] = completable

        try {
            mService?.send(msg)
            return completable.await()
        } catch (e: RemoteException) {
            finishingTasks.remove(taskId)
            throw e
        }
    }

    override suspend fun registerSession(accountUid: String, session: ByteArray): Long {
        if (!isBound) doBindService()

        val clientTaskId = nextClientTaskId++
        val msg = Message.obtain(null, MSG_UPDATE_SESSION)
        msg.data.putString("account", accountUid)
        msg.data.putLong("client_task_id", clientTaskId)
        msg.data.putByteArray("new_session", session)

        msg.replyTo = this@SessionManager.messenger

        val completable = CompletableDeferred<Long>()
        updatingSessions[clientTaskId] = completable

        try {
            mService?.send(msg)
            return completable.await()
        } catch (e: RemoteException) {
            updatingSessions.remove(clientTaskId)
            throw e
        }
    }

    override suspend fun getPollingState(accountUid: String): PollingState {
        if (!isBound) doBindService()

        val msg = Message.obtain(null, MSG_GET_POLLING_STATE)
        msg.data.putString("account", accountUid)
        msg.replyTo = this@SessionManager.messenger

        gettingPollingState.putIfAbsent(accountUid, mutableListOf())

        val completable = CompletableDeferred<PollingState>()
        gettingPollingState[accountUid]!!.add(completable)

        try {
            mService?.send(msg)
            return completable.await()
        } catch (e: RemoteException) {
            gettingPollingState[accountUid]!!.remove(completable)
            throw e
        }
    }

    override fun updatePollingState(
        accountUid: String,
        newState: PollingState,
        newServerSignature: String?
    ) {
        if (!isBound) doBindService()

        val msg = Message.obtain(null, MSG_UPDATE_POLLING_STATE)
        msg.data.putString("account", accountUid)
        msg.data.putInt("state", newState.raw)
        msg.data.putString("server_signature", newServerSignature)
        msg.replyTo = this@SessionManager.messenger

        try {
            mService?.send(msg)
        } catch (_: RemoteException) {

        }
    }

    companion object {
        private const val TAG = "SessionManager"
    }
}