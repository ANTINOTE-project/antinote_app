part of '../tasks.dart';

final class const _SyncEntry({
  required final DateTime at,
  required final SyncType type,
});

final class const TaskScheduler() extends RegisteredTask<Any, Any> {
  static const instance = TaskScheduler();
  static const minScheduleDistance = Duration(minutes: 16);

  @override
  TaskType get type => .SCHEDULE_TASKS;

  @override
  Any? get defaultCache => null;

  @override
  Any? unpackCache(Any base) => null;

  @override
  Any? unpackParameters(Any base) => null;

  @override
  FutureOr<bool> isAvailable(
    AntinoteAccount account,
    AccountRegistry registry,
    RemoteSession session,
    Any? cache,
  ) => session.user.hasAccessToTab(TimetableAccessor.pageId);

  @override
  Future<TaskResponse> run(TaskContext<Any, Any> context) async {
    final today = DateTime.now().toDay(true);
    final tomorrow = today.add(const .new(days: 1)).toDay();

    final (
      todayAppStates,
      tomorrowAppStates,
      offTimeStarts,
      offTimeEnds,
    ) = await context.wrapper.runTask(
      callback: (session) async {
        final now = DateTime.now().copyWith(isUtc: true);

        final offTimeStarts =
            session.user.offTimeParameters?.nextOffPeriodStarts(now, session) ??
            <OffPeriodBoundary>[];
        final offTimeEnds =
            session.user.offTimeParameters?.nextOffPeriodEnds(now, session) ??
            <OffPeriodBoundary>[];

        if (!session.instance.isBusinessDay(today) &&
            !session.instance.isBusinessDay(tomorrow)) {
          return (
            AppStateScheduler.scheduleForDay(
              today,
              events: [],
              params: session.instance,
            ),
            AppStateScheduler.scheduleForDay(
              tomorrow,
              events: [],
              params: session.instance,
            ),
            offTimeStarts,
            offTimeEnds,
          );
        }

        final timetable = await session.access(
          TimetableAccessor.forDay(resource: session.curResource, day: today),
        );

        List<AppStateEntry> getEntriesForDay(Date day) =>
            AppStateScheduler.scheduleForDay(
              day,
              events: eventsForDay(
                timetable.classes
                    .where(
                      (clazz) => clazz.startDate.toDay().isAtSameMomentAs(day),
                    )
                    .toList(),
                session.instance,
              ),
              params: session.instance,
            );

        return (
          getEntriesForDay(today),
          getEntriesForDay(tomorrow),
          offTimeStarts,
          offTimeEnds,
        );
      },
      storage: context.registry.storage,
      options: context.registry.settings.sessionOptions,
    );

    final cutoff = DateTime.now()
        .copyWith(isUtc: true)
        .add(const .new(minutes: 15));

    for (final curDay in [today, tomorrow]) {
      final candidates = _getCandidates(
        curDay,
        appStates: todayAppStates,
        offTimeStarts: offTimeStarts,
        offTimeEnds: offTimeEnds,
      );

      for (final candidate in candidates) {
        if (!candidate.at.isBefore(cutoff)) {
          logger.info(
            'Scheduled next sync to ${candidate.at.toIso8601String()} (local time)',
          );

          await context.bridge.scheduleSync(
            context.account.uid,
            candidate.at.copyWith(isUtc: false).millisecondsSinceEpoch,
            candidate.type,
          );

          return .new(resultType: .SUCCESS);
        }
      }
    }

    return .new(resultType: .NOOP);
  }

  List<_SyncEntry> _getCandidates(
    Date day, {
    required List<AppStateEntry> appStates,
    required List<OffPeriodBoundary> offTimeStarts,
    required List<OffPeriodBoundary> offTimeEnds,
  }) {
    /*
    * Sync schedule is the following:
    * - On non-business days:
    *   * Sync at 7 am and 8 pm if there are no off time periods
    *   * Always sync at 1 pm
    * - On business days:
    *   * Always sync at the start of an off time period (if there's one)
    *   * Always sync just after the end of an off time period (if there's one)
    *   * Sync 2 hours and 1 hour before classes start and after classes end
    *   * Sync 15 minutes before each break, pause, and lunch
    */

    final relevantOffTimeEnds = offTimeEnds
        .where((boundary) => boundary.at.toDay().isAtSameMomentAs(day))
        .map((e) => _SyncEntry(at: e.at, type: .complete));
    final relevantOffTimeStarts = offTimeStarts
        .where((boundary) => boundary.at.toDay().isAtSameMomentAs(day))
        .map((e) => _SyncEntry(at: e.at, type: .complete));

    if ((appStates.firstOrNull?.classRelation ?? .none) == .none) {
      return [
        if (relevantOffTimeEnds.isEmpty)
          .new(at: day.copyWith(hour: 7), type: .complete)
        else
          ...relevantOffTimeEnds,

        .new(at: day.copyWith(hour: 13), type: .complete),

        if (relevantOffTimeStarts.isEmpty)
          .new(at: day.copyWith(hour: 20), type: .complete)
        else
          ...relevantOffTimeStarts,
      ];
    } else {
      final classesStart = appStates
          .elementAtOrNull(
            appStates.indexWhere((element) => element.classRelation == .during),
          )
          ?.range
          .start;
      final classesEnd = appStates
          .elementAtOrNull(
            appStates.indexWhere((element) => element.classRelation == .after),
          )
          ?.range
          .start;

      assert(classesStart != null, 'Business day but no class start');
      assert(classesEnd != null, 'Business day but no class end');

      return [
        ...relevantOffTimeEnds,
        .new(
          at: classesStart!.subtract(const .new(hours: 2)),
          type: .breakTime,
        ),
        .new(at: classesStart.subtract(const .new(hours: 1)), type: .breakTime),

        ...appStates
            .where(
              (entry) =>
                  entry.classRelation == .during &&
                  const <AppState>[
                    .classBreak,
                    .pause,
                    .lunch,
                  ].contains(entry.state),
            )
            .map(
              (e) => .new(
                at: e.range.start.subtract(const .new(minutes: 15)),
                type: switch (e.state) {
                  .classBreak => .breakTime,
                  .pause => .pause,
                  .lunch => .lunch,
                  _ => throw UnimplementedError(),
                },
              ),
            ),

        .new(at: classesEnd!.add(const .new(hours: 1)), type: .breakTime),
        .new(at: classesEnd.add(const .new(hours: 2)), type: .breakTime),
        ...relevantOffTimeStarts,
      ];
    }
  }
}
