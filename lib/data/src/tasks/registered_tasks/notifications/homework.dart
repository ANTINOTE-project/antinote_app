part of '../../tasks.dart';

typedef HomeworkCache = TaskData_NotificationCache;
typedef HomeworkMetadata = TaskData_NotificationCache_ItemEntry_EmptyMetadata;

final class const HomeworkNotificationsTask()
    extends NotificationTask<Homework, HomeworkMetadata> {
  static const instance = HomeworkNotificationsTask();
  static const weeksBefore = 2;
  static const weeksAfter = 3;
  static final FlutterLocalNotificationsPlugin plugin = .new();

  @override
  TaskType get type => .SYNC_HOMEWORK_NOTIFICATIONS;

  @override
  HomeworkMetadata? createMetadata(
    TaskContext<NotificationCache, Any> context,
    HomeworkMetadata? prevMetadata,
    Homework? data,
  ) => data == null ? null : HomeworkMetadata.getDefault();

  @override
  HomeworkMetadata? get defaultMetadata => .create();

  @override
  FutureOr<bool> isAvailable(
    AntinoteAccount account,
    AccountRegistry registry,
    RemoteSession session,
    HomeworkCache? cache,
  ) async => session.user.hasAccessToTab(NotebookSection.homework.pageId);

  @override
  Future<Iterable<Homework>> fetchData(
    TaskContext<NotificationCache, Any> context,
    RemoteSession session,
  ) async {
    final startDay = (session.instance.demoDateTime ?? DateTime.now())
        .subtract(const .new(days: weeksBefore * DateTime.daysPerWeek))
        .toDay(true);
    final endDay = startDay
        .add(
          const .new(days: (weeksBefore + weeksAfter) * DateTime.daysPerWeek),
        )
        .toDay();
    final range = DateRange(start: startDay, end: endDay);
    final baseWeekNumber = session.instance.getWeekNumberForDate(startDay);
    final endWeekNumber = session.instance.getWeekNumberForDate(endDay);
    final page = await session.access(
      NotebookPageAccessor(
        section: .homework,
        weeks: {
          for (int i = baseWeekNumber; i <= endWeekNumber; i++)
            i.clamp(
              session.instance.firstWeekNumber,
              session.instance.getWeekNumberForDate(session.instance.lastDate),
            ),
        },
      ),
    );

    return (page.homeworkSet?.homeworks ?? []).where(
      (element) => range.contains(element.deadlineDate),
    );
  }

  @override
  FutureOr<bool> updateItem(
    TaskContext<NotificationCache, Any> context,
    String key,
    HomeworkMetadata? prevMetadata,
    Homework? homework,
    HomeworkMetadata? curMetadata,
  ) async {
    /*
    * Here's the rule for the notification importance:
    * - When a new homework is published, importance is set to high
    * - When a homework is deleted, the notification is cancelled
    * - When the homework is marked as done, the notification is cancelled
    *
    * We post every homework that's not marked as done and we actively remove
    * past homework that's completed.
    * */

    if (homework == null) {
      await plugin.cancel(id: 0, tag: key);
      return false;
    }

    int remainingDays = homework.deadlineDate
        .difference(DateTime.now().toDay(true))
        .inDays;

    Importance importance = switch (true) {
      _ when remainingDays <= 0 => .max,
      _ when remainingDays == 1 => .high,

      _ => .defaultImportance,
    };

    if (remainingDays <= 0 && homework.isDone) {
      await plugin.cancel(id: 0, tag: key);
      return false;
    }

    if (homework.isDone) return false;

    final homeworksChannel = AndroidNotificationDetails(
      homeworkNotificationChannel,
      context.l10n.homeworks,
      subText: context.l10n.given(homework.givenDate),
      channelDescription: context.l10n.homeworksNotificationDescription,
      tag: key,
      icon: 'rounded_task_24',
      color: Color(homework.backgroundColor),
      onlyAlertOnce: true,
      colorized: true,
      groupKey: homework.deadlineDate.toIso8601String(),
      category: .reminder,
      importance: importance,

      when: homework.deadlineDate.millisecondsSinceEpoch,
      styleInformation: const DefaultStyleInformation(true, false),
      actions: [
        if (homework.isDone)
          .new(
            'mark_not_done',
            context.l10n.homeworkNotDoneStudent,
            cancelNotification: false,
          )
        else
          .new(
            'mark_done',
            context.l10n.homeworkDoneStudent,
            cancelNotification: false,
          ),
      ],
    );
    final notificationDetails = NotificationDetails(android: homeworksChannel);

    await plugin.show(
      id: 0,
      title: homework.subject.name!,
      body: homework.description,
      notificationDetails: notificationDetails,
      payload: key,
    );

    final summaryNotificationDetails = AndroidNotificationDetails(
      homeworkNotificationChannel,
      context.l10n.homeworks,
      // subText: '${curHomeworks.length - toDo}/${curHomeworks.length}',
      when: homework.deadlineDate.millisecondsSinceEpoch,
      channelDescription: context.l10n.homeworksNotificationDescription,
      groupKey: homework.deadlineDate.toIso8601String(),
      tag: homework.deadlineDate.toIso8601String(),
      setAsGroupSummary: true,
      icon: 'rounded_task_24',

      importance: importance,
    );

    // TODO: add localization
    await plugin.show(
      id: 1,
      title:
          'You have homeworks due for ${homework.deadlineDate.asRelativeDateL10n(context.l10n)}',
      notificationDetails: .new(android: summaryNotificationDetails),
    );

    return true;
  }
}
