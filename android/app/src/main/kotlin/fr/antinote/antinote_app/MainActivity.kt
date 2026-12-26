package fr.antinote.antinote_app

import android.content.pm.ApplicationInfo
import android.util.Log
import fr.antinote.antinote_app.auth.LoginManager
import fr.antinote.antinote_app.calendar.CalendarManager
import fr.antinote.antinote_app.pigeon_posts.NativeCalendarManager
import fr.antinote.antinote_app.pigeon_posts.NativeCalendarManagerRegistrar
import fr.antinote.antinote_app.pigeon_posts.NativeLoginManager
import fr.antinote.antinote_app.pigeon_posts.NativeLoginManagerRegistrar
import fr.antinote.antinote_app.pigeon_posts.NativeSessionManager
import fr.antinote.antinote_app.pigeon_posts.NativeSessionManagerRegistrar
import fr.antinote.antinote_app.pigeon_posts.NativeTaskBridge
import fr.antinote.antinote_app.pigeon_posts.NativeTaskBridgeRegistrar
import fr.antinote.antinote_app.session.SessionManager
import fr.antinote.antinote_app.tasks.Bridge
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : GroupedFlutterFragmentActivity() {
    companion object {
        private const val TAG = "StudiesManagement"
    }

    lateinit var loginManager: LoginManager
    lateinit var sessionManager: SessionManager
    lateinit var calendarManager: CalendarManager
    lateinit var taskBridge: Bridge
    private var isFirstLaunch = true

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        loginManager = LoginManager(applicationContext, this)
        NativeLoginManagerRegistrar().register(
            loginManager, flutterEngine
        )
        sessionManager =
            SessionManager(applicationContext, flutterEngine)
        NativeSessionManagerRegistrar().register(
            sessionManager, flutterEngine
        )
        calendarManager = CalendarManager(applicationContext)
        NativeCalendarManagerRegistrar().register(
            calendarManager,
            flutterEngine
        )
        taskBridge = Bridge(applicationContext)
        NativeTaskBridgeRegistrar().register(
            taskBridge,
            flutterEngine
        )

        // Is in debug mode
        if ((applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE) != 0) {
            Log.i(TAG, "Listening for new isolates to restart service on hot restart")
            flutterEngine.dartExecutor.setIsolateServiceIdListener {
                if (isFirstLaunch) {
                    isFirstLaunch = false
                } else {
                    Log.i(TAG, "Detected a hot restart, restarting service connection")
                    // This should restart the service when we hot restart if nothing else is going on.
                    sessionManager.doUnbindService()
                    sessionManager.doBindService()
                }
            }
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        NativeLoginManagerRegistrar().unregister(loginManager, flutterEngine)
        NativeSessionManagerRegistrar().unregister(sessionManager, flutterEngine)
        NativeCalendarManagerRegistrar().unregister(calendarManager, flutterEngine)
        NativeTaskBridgeRegistrar().unregister(taskBridge, flutterEngine)
    }

    override fun onDestroy() {
        sessionManager.doUnbindService()
        super.onDestroy()
    }
}
