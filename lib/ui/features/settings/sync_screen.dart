import 'package:antinote_app/data/data.dart';
import 'package:antinote_app/data/protos/tasks.pb.dart';
import 'package:antinote_app/ui/features/shell/tab.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/button.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

class SettingsSyncScreen extends StatefulWidget {
  const SettingsSyncScreen({super.key, required this.accountUid});

  final String accountUid;

  @override
  State<SettingsSyncScreen> createState() => _SettingsSyncScreenState();
}

class _SettingsSyncScreenState extends State<SettingsSyncScreen>
    with PageMixin<SettingsSyncScreen> {
  bool accountFound = false;

  late Map<BackgroundTaskType, BackgroundTaskData> data;
  late Map<BackgroundTaskType, bool> availableTasks;

  bool accountValid(AntinoteAccount? account) {
    return account != null && !account.storeSecurely;
  }

  Future<void> saveData() async {
    final ar = context.ar;

    final account = await context.ar.storage.getAccount(widget.accountUid);

    if (!accountValid(account)) {
      accountFound = false;
      return;
    }

    await ar.storage.updateAccount(
      account!.rebuild((acc) {
        acc.taskData.clear();
        for (final pair in data.entries) {
          acc.taskData[pair.key.value] = pair.value;
        }
      }),
      widget.accountUid,
    );

    for (final pair in data.entries) {
      data[pair.key] = pair.value.deepCopy();
    }
  }

  Future<void> toggleCalendarSync(bool value) async {
    if (!(await Permission.calendarFullAccess.isGranted)) {
      await Permission.calendarFullAccess.request();
    }

    if (!(await Permission.calendarFullAccess.isGranted)) {
      value = false;
    }

    final taskData =
        (data[BackgroundTaskType.SYNC_CALENDAR] ??
        BackgroundTaskData(type: .SYNC_CALENDAR));

    data[BackgroundTaskType.SYNC_CALENDAR] = taskData.updateCache(
      getCache: CalendarTask.instance.getCache,
      transform: (cache) => cache..enabled = value,
    );

    await saveData();
    if (mounted) setState(() {});
  }

  Future<bool>? runningSync;

  @override
  Widget buildLoaded(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    bool partial,
  ) {
    final appBar = AppBar(
      title: Text(context.l10n.accountSyncSettings),
      notificationPredicate: appBarNotificationPredicate,
    );

    if (!accountFound) {
      return Scaffold(
        appBar: appBar,
        body: buildLoadingIndicator(
          slivers: [
            SliverFillRemaining(
              child: Center(child: Text(context.l10n.accountNotFound)),
            ),
          ],
        ),
      );
    }

    return FutureBuilder(
      future: runningSync,
      builder: (context, snapshot) {
        final syncing = <ConnectionState>[
          .active,
          .waiting,
        ].contains(snapshot.connectionState);

        return Scaffold(
          appBar: appBar,

          floatingActionButtonLocation: .centerFloat,
          floatingActionButton: Padding(
            padding: const .symmetric(horizontal: 12),
            child: Builder(
              builder: (context) {
                if (syncing) {
                  return ButtonWidget(
                    enabled: false,
                    onPressed: () {
                      context.ar.storage.cancelManualSync(widget.accountUid);
                    },
                    icon: HugeIconsSolid.stop,
                    label: context.l10n.syncing,
                    variant: .dangerous,
                  );
                }

                if (snapshot.data == null) {
                  return ButtonWidget(
                    onPressed: () {
                      setState(() {
                        runningSync = context.ar.storage.manuallySync(
                          widget.accountUid,
                        );
                      });
                    },
                    label: context.l10n.sync,
                    variant: .secondary,
                  );
                } else if (snapshot.data == true) {
                  return ButtonWidget(
                    onPressed: () {
                      setState(() {
                        runningSync = context.ar.storage.manuallySync(
                          widget.accountUid,
                        );
                      });
                    },
                    label: context.l10n.syncSuccessful,
                    variant: .tertiary,
                  );
                } else {
                  return ButtonWidget(
                    onPressed: () {
                      setState(() {
                        runningSync = context.ar.storage.manuallySync(
                          widget.accountUid,
                        );
                      });
                    },
                    label: context.l10n.syncFailed,
                  );
                }
              },
            ),
          ),

          body: buildLoadingIndicator(
            slivers: [
              SliverPadding(
                padding: const .symmetric(horizontal: 12),
                sliver: SliverMainAxisGroup(
                  slivers: [
                    ListWidget.list(
                      items: [
                        .new(
                          title: Text(context.l10n.calendarSync),
                          subtitle: Text(context.l10n.calendarSyncSubtitle),
                          switchValue:
                              data[BackgroundTaskType.SYNC_CALENDAR]
                                  ?.typedCache(
                                    getCache: CalendarTask.instance.getCache,
                                  )
                                  ?.enabled ??
                              false,
                          onSwitchChanged: syncing ? null : toggleCalendarSync,
                        ),
                      ],
                    ),

                    const SliverPadding(padding: .only(top: 12)),

                    Builder(
                      builder: (context) {
                        Future<void> toggle(
                          BackgroundTaskType type,
                          bool value,
                        ) async {
                          if (!(await Permission.notification.isGranted)) {
                            await Permission.notification.request();
                          }

                          if (!(await Permission.notification.isGranted)) {
                            value = false;
                          }

                          data[type] = (data[type] ?? .new(type: type))
                              .updateCache(
                                getCache: BackgroundTask.tasks
                                    .firstWhere((task) => task.type == type)
                                    .getCache,
                                transform: (cache) =>
                                    (cache
                                          as BackgroundTaskData_NotificationCache)
                                      ..enabled = value,
                              );

                          await saveData();
                          if (mounted) setState(() {});
                        }

                        Future<void> Function(bool value)? makeToggle(
                          BackgroundTaskType type,
                        ) {
                          if (syncing) return null;

                          if (!BackgroundTask.tasks.any(
                            (task) => task.type == type,
                          )) {
                            return null;
                          }

                          return (value) => toggle(type, value);
                        }

                        return ListWidget.list(
                          items: [
                            .new(
                              title: Text(context.l10n.newsSync),
                              subtitle: Text(context.l10n.newsSyncSubtitle),
                              switchValue:
                                  data[BackgroundTaskType
                                          .SYNC_NEWS_NOTIFICATIONS]
                                      ?.typedCache(
                                        // TODO Change task
                                        getCache: HomeworkNotificationsTask
                                            .instance
                                            .getCache,
                                      )
                                      ?.enabled ??
                                  false,
                              onSwitchChanged: makeToggle(
                                .SYNC_NEWS_NOTIFICATIONS,
                              ),
                            ),
                            .new(
                              title: Text(context.l10n.discussionSync),
                              subtitle: Text(
                                context.l10n.discussionSyncSubtitle,
                              ),
                              switchValue:
                                  data[BackgroundTaskType.SYNC_DM_NOTIFICATIONS]
                                      ?.typedCache(
                                        // TODO Change task
                                        getCache: HomeworkNotificationsTask
                                            .instance
                                            .getCache,
                                      )
                                      ?.enabled ??
                                  false,
                              onSwitchChanged: makeToggle(
                                .SYNC_DM_NOTIFICATIONS,
                              ),
                            ),
                            .new(
                              title: Text(context.l10n.homeworkSync),
                              subtitle: Text(context.l10n.homeworkSyncSubtitle),
                              switchValue:
                                  data[BackgroundTaskType
                                          .SYNC_HOMEWORK_NOTIFICATIONS]
                                      ?.typedCache(
                                        getCache: HomeworkNotificationsTask
                                            .instance
                                            .getCache,
                                      )
                                      ?.enabled ??
                                  false,
                              onSwitchChanged: makeToggle(
                                .SYNC_HOMEWORK_NOTIFICATIONS,
                              ),
                            ),
                            .new(
                              title: Text(context.l10n.gradeSync),
                              subtitle: Text(context.l10n.gradeSyncSubtitle),
                              switchValue:
                                  data[BackgroundTaskType
                                          .SYNC_GRADE_NOTIFICATIONS]
                                      ?.typedCache(
                                        // TODO Change task
                                        getCache: HomeworkNotificationsTask
                                            .instance
                                            .getCache,
                                      )
                                      ?.enabled ??
                                  false,
                              onSwitchChanged: makeToggle(
                                BackgroundTaskType.SYNC_GRADE_NOTIFICATIONS,
                              ),
                            ),
                            .new(
                              title: Text(context.l10n.menuSync),
                              subtitle: Text(context.l10n.menuSyncSubtitle),
                              switchValue:
                                  data[BackgroundTaskType
                                          .SYNC_MENU_NOTIFICATIONS]
                                      ?.typedCache(
                                        // TODO Change task
                                        getCache: HomeworkNotificationsTask
                                            .instance
                                            .getCache,
                                      )
                                      ?.enabled ??
                                  false,
                              onSwitchChanged: makeToggle(
                                BackgroundTaskType.SYNC_MENU_NOTIFICATIONS,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Future<void> loadPage() async {
    final ar = context.ar;
    final account = await ar.storage.getAccount(widget.accountUid);

    if (!accountValid(account)) {
      accountFound = false;
      return;
    }

    accountFound = true;

    data = account!.taskData.map(
      (key, value) => .new(
        BackgroundTaskType.valueOf(key) ?? BackgroundTaskType.SYNC_CALENDAR,
        value,
      ),
    );

    if (!ar.managesAccount(widget.accountUid)) {
      await ar.loadAccount(widget.accountUid, pick: false);
    }
    await ar.runRawTask(
      callback: (session) {
        availableTasks = {
          for (final task in BackgroundTask.tasks)
            task.type: task.isAvailable(
              account,
              session,
              data[task.type] == null
                  ? task.defaultCache
                  : task.getCache(data[task.type]!),
            ),
        };
      },
      channels: {},
      forceAccountId: widget.accountUid,
      debugLabel: 'Check which notification types can be fetched',
    );
  }
}
