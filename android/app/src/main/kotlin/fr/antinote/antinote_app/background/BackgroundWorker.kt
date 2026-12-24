package fr.antinote.antinote_app.background

import android.content.Context
import android.util.Log
import android.widget.Toast
import androidx.annotation.MainThread
import androidx.core.app.NotificationChannelCompat
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.work.CoroutineWorker
import androidx.work.Data
import androidx.work.ForegroundInfo
import androidx.work.WorkerParameters
import com.baseflow.permissionhandler.PermissionHandlerPlugin
import com.dexterous.flutterlocalnotifications.FlutterLocalNotificationsPlugin
import com.google.protobuf.InvalidProtocolBufferException
import com.google.protobuf.kotlin.toByteString
import fr.antinote.antinote_app.App
import fr.antinote.antinote_app.R
import fr.antinote.antinote_app.auth.LoginManager
import fr.antinote.antinote_app.calendar.CalendarManager
import fr.antinote.antinote_app.pigeon_posts.BackgroundManagerRegistrar
import fr.antinote.antinote_app.pigeon_posts.NativeBackgroundClient
import fr.antinote.antinote_app.pigeon_posts.NativeBackgroundClientRegistrar
import fr.antinote.antinote_app.pigeon_posts.NativeCalendarManagerRegistrar
import fr.antinote.antinote_app.pigeon_posts.NativeLoginManagerRegistrar
import fr.antinote.antinote_app.pigeon_posts.NativeSessionManagerRegistrar
import fr.antinote.antinote_app.pigeon_posts.TaskMessageType
import fr.antinote.antinote_app.proto.BackgroundTaskRequest
import fr.antinote.antinote_app.proto.BackgroundTaskResponse
import fr.antinote.antinote_app.proto.BackgroundTaskType
import fr.antinote.antinote_app.session.SessionManager
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.FlutterEngineGroup
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugins.sharedpreferences.SharedPreferencesPlugin
import kotlinx.coroutines.CompletableDeferred
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.async
import kotlinx.coroutines.currentCoroutineContext
import kotlinx.coroutines.job
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class BackgroundWorker(appContext: Context, workerParams: WorkerParameters) :
    CoroutineWorker(appContext, workerParams) {
    companion object {
        const val TAG = "SyncAdapter"
        const val BACKGROUND_TASK_CHANNEL_ID = "fr.antinote.app.background"

        val SYNC_TASK_TYPES = arrayOf(
            BackgroundTaskType.SYNC_CALENDAR,
            BackgroundTaskType.SYNC_DM_NOTIFICATIONS,
            BackgroundTaskType.SYNC_GRADE_NOTIFICATIONS,
            BackgroundTaskType.SYNC_HOMEWORK_NOTIFICATIONS,
            BackgroundTaskType.SYNC_MENU_NOTIFICATIONS,
            BackgroundTaskType.SYNC_NEWS_NOTIFICATIONS,
            BackgroundTaskType.SYNC_TIMETABLE_NOTIFICATIONS
        )

        const val KEY_DATA = "d"
    }

    lateinit var mainScope: CoroutineScope

    val res: MutableMap<String, MutableMap<Long, CompletableDeferred<ByteArray>>> = mutableMapOf()

    inner class Manager : NativeBackgroundClient {
        val readySignal: CompletableDeferred<Boolean> = CompletableDeferred()

        override fun onReady(success: Boolean) {
            if (!readySignal.isCompleted) {
                readySignal.complete(success)
            } else {
                Log.w(TAG, "Runner sent again an onReady signal ($success).")
            }
        }

        override fun taskFinished(accountUid: String, index: Long, response: ByteArray) {
            // The method could get called even before runTasks returns, we don't know if the map is
            // properly built...
            if (!res.containsKey(accountUid)) res[accountUid] = mutableMapOf()
            if (!res[accountUid]!!.containsKey(index)) {
                res[accountUid]!![index] = CompletableDeferred(response)
            } else {
                res[accountUid]!![index]!!.complete(response)
            }
        }

        override fun displayMessage(messageType: TaskMessageType) {
            Toast.makeText(
                applicationContext, when (messageType) {
                    TaskMessageType.MISSING_CALENDAR_PERMISSION -> R.string.calendar_permission_message
                    TaskMessageType.MISSING_NOTIFICATION_PERMISSION -> R.string.notification_permission_message
                }, Toast.LENGTH_SHORT
            ).show()
        }

        override suspend fun killRunner() {
            val app = (applicationContext as App)
            if (app.backgroundEngineLock?.isActive ?: false) {
                app.backgroundEngineLock?.join()
            }
            if (app.backgroundEngine != null) {
                app.backgroundEngineLock =
                    withContext(Dispatchers.Main) { async { destroyEngine() } }
                app.backgroundEngineLock!!.await()
            }
        }
    }

    override suspend fun doWork(): Result {
        mainScope = CoroutineScope(
            SupervisorJob(currentCoroutineContext().job) + Dispatchers.Main
        )

        val rawReqs = inputData.getByteArray(KEY_DATA)
        val app = (applicationContext as App)
        var clientId: Long? = null

        try {
            val reqs = BackgroundTaskRequest.Bundle.parseFrom(rawReqs)

            if (reqs.requestsCount == 0) {
                Log.v(TAG, "Work request did not contain any task requests...")
                return Result.success()
            }

            Log.i(TAG, "Executing ${reqs.requestsCount} requests for background tasks...")

            val client = createClient() ?: return Result.retry()
            clientId = client
            val manager = BackgroundManagerRegistrar().getInstance(app.backgroundEngine!!)!!


            val scheduled =
                manager.runTasks(mapOf(*reqs.requestsList.mapIndexed { index, request -> index.toLong() to request.toByteArray() }
                    .toTypedArray()), client)

            for (workingAccountUid in scheduled.keys) {
                res[workingAccountUid] = res[workingAccountUid] ?: mutableMapOf()
                for (index in scheduled[workingAccountUid]!!) {
                    res[workingAccountUid]!!.computeIfAbsent(index) { CompletableDeferred() }
                }
            }

            val outputData = Data.Builder()

            for (accUid in res.keys) {
                val bundleBuilder = BackgroundTaskResponse.Bundle.newBuilder()
                for (index in res[accUid]!!.keys) {
                    val output = res[accUid]!![index]!!.await()
                    bundleBuilder.putResponses(index, output.toByteString())
                }

                outputData.putByteArray(accUid, bundleBuilder.build().toByteArray())
            }

            return Result.success(outputData.build())

        } catch (e: InvalidProtocolBufferException) {
            Log.e(TAG, "Failed to decode protobuf for background tasks.", e)
            return Result.failure()
        } finally {
            if (clientId != null) {
                if (app.backgroundEngineLock?.isActive ?: false) {
                    app.backgroundEngineLock?.join()
                }
                if (app.backgroundEngine != null) {
                    BackgroundManagerRegistrar().getInstance(app.backgroundEngine!!)!!
                        .unregisterClient(clientId)
                }
            }
        }
    }

    suspend fun createClient(): Long? {
        val app = (applicationContext as App)

        if (app.backgroundEngineLock?.isActive ?: false) {
            app.backgroundEngineLock?.join()
        }

        if (app.backgroundEngine == null) {
            app.backgroundEngineLock =
                mainScope.async { createEngine() }
            app.backgroundEngineLock!!.await()
            Log.i(TAG, "Created background runner engine!")
        }

        Log.i(TAG, "Registering client to background runner...")
        val client =
            BackgroundManagerRegistrar().getInstance(app.backgroundEngine!!)!!.registerClient()
        NativeBackgroundClientRegistrar().register(
            Manager(), app.backgroundEngine!!, client.toString()
        )
        Log.i(TAG, "Created client with ID $client!")

        return client
    }

    @MainThread
    suspend fun createEngine() {
        val app = (applicationContext as App)
        if (app.backgroundEngine != null) return

        val flutterLoader = FlutterInjector.instance().flutterLoader()
        flutterLoader.startInitialization(applicationContext)
        flutterLoader.ensureInitializationComplete(applicationContext, null)

        val entrypoint = DartExecutor.DartEntrypoint(
            flutterLoader.findAppBundlePath(), "backgroundMain"
        )

        val options = FlutterEngineGroup.Options(applicationContext).apply {
            automaticallyRegisterPlugins = false
            dartEntrypoint = entrypoint
        }

        val backgroundManager = Manager()

        Log.i(TAG, "Starting background engine and waiting for ready signal...")
        app.backgroundEngine = app.engineGroup.createAndRunEngine(options).apply {
            plugins.add(SharedPreferencesPlugin())
            plugins.add(PermissionHandlerPlugin())
            plugins.add(FlutterLocalNotificationsPlugin())

            val calendarManager = CalendarManager(applicationContext)
            val sessionManager = SessionManager(applicationContext, this)
            val loginManager = LoginManager(applicationContext, null)

            // We can apparently create a mini-plugin just for that to run before the entrypoint!
            plugins.add(object : FlutterPlugin {
                override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
                    NativeCalendarManagerRegistrar().register(
                        calendarManager, binding
                    )
                    NativeLoginManagerRegistrar().register(loginManager, binding)
                    NativeSessionManagerRegistrar().register(sessionManager, binding)

                    // Important: We register the first client with ID -1 without asking first the
                    // runner, so that it can access the host methods at whatever moment.
                    NativeBackgroundClientRegistrar().register(backgroundManager, binding, "-1")
                }

                override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
                    NativeCalendarManagerRegistrar().unregister(
                        calendarManager, binding
                    )
                    NativeLoginManagerRegistrar().unregister(loginManager, binding)
                    NativeSessionManagerRegistrar().unregister(sessionManager, binding)
                    NativeBackgroundClientRegistrar().unregister(backgroundManager, binding, "-1")
                }

            })
        }

        backgroundManager.readySignal.await()
        Log.i(TAG, "Background engine is ready!")
        return
    }

    fun destroyEngine() {
        val app = (applicationContext as App)

        app.backgroundEngine?.destroy()
        app.backgroundEngine = null
    }

    override suspend fun getForegroundInfo(): ForegroundInfo {
        NotificationManagerCompat.from(applicationContext).createNotificationChannel(
            NotificationChannelCompat.Builder(
                BACKGROUND_TASK_CHANNEL_ID, NotificationManagerCompat.IMPORTANCE_DEFAULT
            ).build()
        )

        return ForegroundInfo(
            0, NotificationCompat.Builder(applicationContext, BACKGROUND_TASK_CHANNEL_ID).run {
                setContentTitle(applicationContext.getString(R.string.syncing))
                setSmallIcon(R.drawable.rounded_sync_arrow_down_24)

                build()
            })
    }
}