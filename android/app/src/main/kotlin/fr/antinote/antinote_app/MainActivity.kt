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
import fr.antinote.antinote_app.session.SessionManager
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : GroupedFlutterFragmentActivity() {
    companion object {
        private const val TAG = "StudiesManagement"
    }

    lateinit var sessionManager: SessionManager
    private var isFirstLaunch = true

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        sessionManager =
            SessionManager(applicationContext, flutterEngine)
        NativeLoginManagerRegistrar().register(
            LoginManager(applicationContext, this), flutterEngine
        )
//        NativeLoginManager.setUp(
//            flutterEngine.dartExecutor.binaryMessenger,
//        )
        NativeSessionManagerRegistrar().register(
            sessionManager, flutterEngine
        )
//        NativeSessionManager.setUp(flutterEngine.dartExecutor.binaryMessenger, sessionManager)
        NativeCalendarManagerRegistrar().register(
            CalendarManager(applicationContext),
            flutterEngine
        )
//        NativeCalendarManager.setUp(
//            flutterEngine.dartExecutor.binaryMessenger,
//            CalendarManager(applicationContext)
//        )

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

        super.configureFlutterEngine(flutterEngine)
    }

    override fun onDestroy() {
        sessionManager.doUnbindService()
        super.onDestroy()
    }
}
