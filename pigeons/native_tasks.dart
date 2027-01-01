import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/data/src/pigeon_posts/native_tasks.g.dart',
    dartOptions: DartOptions(),
    kotlinOut: 'android/app/src/main/kotlin/fr/antinote/antinote_app/pigeon_posts/NativeTasks.g.kt',
    kotlinOptions: KotlinOptions(
      errorClassName: 'TasksManagerError',
      package: 'fr.antinote.antinote_app.pigeon_posts',

      useJni: true,
      jniClassPaths: [
        'build/app/intermediates/built_in_kotlinc/devPlaystoreRelease/compileDevPlaystoreReleaseKotlin/classes/',
        'build/app/intermediates/built_in_kotlinc/devPlaystoreDebug/compileDevPlaystoreDebugKotlin/classes/',
      ],
    ),
    dartPackageName: 'antinote_app',
  ),
)
//
//
/// A collection of messages that can be sent as snackbars in any context and
/// that are localized.
enum TaskMessageType {
  missingCalendarPermission,
  missingNotificationPermission,
}

/// The type of sync "thoroughness" to perform.
enum SyncType { complete, lunch, breakTime, pause }

@FlutterApi()
abstract class BackgroundManager {
  @async
  /// Creates a client on the runner side, then returns it ID that's required to
  /// call [runTasks]. No ID will be provided if the initialization failed.
  int? registerClient();

  /// Removes the client from the list.
  void unregisterClient(int client);

  @async
  /// [requests] is a list of [BackgroundTaskRequest]s that are indexed.
  /// It returns the scheduled tasks map to which accounts it will run on.
  /// WARNING! [taskFinished] may be called before this returns.
  Map<String, List<int>> runTasks(Map<int, Uint8List> requests, int client);
}

const String timetableNotificationChannel =
    'fr.antinote.antinote_app.timetable';
const String newsNotificationChannel = 'fr.antinote.antinote_app.news';
const String dmNotificationChannel = 'fr.antinote.antinote_app.dm';
const String homeworkNotificationChannel = 'fr.antinote.antinote_app.homeworks';
const String gradesNotificationChannel = 'fr.antinote.antinote_app.grades';
const String menusNotificationChannel = 'fr.antinote.antinote_app.menus';

@HostApi()
/// Acts as a bridge between native features of the OS and the tasks that need
/// to access them.
abstract class NativeTaskBridge {
  /// We use toasts as those can be seen whatever the context is (almost).
  void displayMessage(TaskMessageType messageType);

  /// Creates the different notification channels for a specific account.
  void initNotificationChannels(String accountUid, String accountName);

  /// Schedules the next sync task around the specified time.
  void scheduleSync(String accountUid, int timestamp, SyncType type);
}

@HostApi()
/// Manages the relation with the [BackgroundManager] and is a gateway for
/// system actions to perform in tasks tasks.
abstract class NativeBackgroundManager {
  /// Called once the Flutter-side [BackgroundManager] is set up (or has failed
  /// to set up).
  void onReady(bool success);

  @async
  /// Sent when all clients have been disconnected. The base client may ignore
  /// this call and keep the runner working as usual if it wants to reuse it.
  void killRunner();
}

@HostApi()
/// Represents a client to the tasks runner. Each client must have its ID
/// as its instance name so that the manager knows who to address to.
abstract class NativeBackgroundClient {
  /// Called when a task is finished. Other packets with the same index may be
  /// sent because the task may still be running on other accounts.
  void taskFinished(String accountUid, int index, Uint8List response);
}
