part of '../background_manager.dart';

typedef CalendarCache = BackgroundTaskData_CalendarCache;

final class const CalendarTask() extends BackgroundTask<CalendarCache> {
  static const instance = CalendarTask();

  @override
  BackgroundTaskType get type => .SYNC_CALENDAR;

  @override
  CalendarCache? get defaultCache => CalendarCache(enabled: false);

  @override
  CalendarCache? unpack(Any base) =>
      base.unpackInto(CalendarCache.getDefault());

  @override
  bool isAvailable(
    AntinoteAccount account,
    RemoteSession session,
    CalendarCache? cache,
  ) =>
      session.user.hasAccessToTab(TimetableAccessor.pageId) &&
      cache?.enabled == true;

  @override
  Future<BackgroundTaskResponse> run(TaskContext context) async {
    final errorResp = await checkPermission(
      () => Permission.calendarFullAccess.status,
      Permission.calendarFullAccess.request,
      .missingCalendarPermission,
    );
    if (errorResp != null) return .new(resultType: errorResp);

    final (timetables, user, instanceDomain, address) = await context.wrapper
        .runTask(
          callback: (session) async {
            final timetables = <UserResource, List<RecurringClass<Class>>>{};
            for (final resource
                in (session.user.childResources.isEmpty
                    ? [session.user.rootResource]
                    : session.user.childResources)) {
              if (!context.mounted) throw StateError('Cancelled');

              final recurringTimetable = RecurringTimetable.decode(
                session,
                await session.access(
                  TimetableAccessor.forYear(
                    resource: session.curResource,
                    session: session,
                  ),
                ),
              );
              if (recurringTimetable.recurringClasses == null) continue;
              timetables[resource] = recurringTimetable.recurringClasses!;
            }

            return (
              timetables,
              session.user,
              session.stack.baseUrl.authority,
              session.instance.establishmentName,
            );
          },
          storage: context.registry.storage,
          options: context.registry.settings.sessionOptions,
          debugLabel: 'Run background calendar task',
          retry: true,
        );

    if (!context.mounted) throw StateError('Cancelled');
    final existingCalendars = await _calendarManager.listCalendars(
      context.wrapper.accountUid,
    );
    for (final MapEntry(key: resource, value: timetable)
        in timetables.entries) {
      final resourceVisualId = resource.visualId;
      var calendar = existingCalendars
          .cast<ExistingCalendarEntry?>()
          .firstWhere(
            (element) => element!.resourceVisualId == resourceVisualId,
            orElse: () => null,
          );
      if (calendar == null) {
        final colorId = Random().nextInt(Colors.accents.length);
        if (!context.mounted) throw StateError('Cancelled');
        calendar = await _calendarManager.insertNewCalendar(
          NewCalendarEntry(
            displayName: user.name == resource.name
                ? context.l10n.timetable
                : context.l10n.resourceTimetable(resource.name),
            accountUid: context.wrapper.accountUid,
            resourceVisualId: resourceVisualId,
            color: Colors.accents[colorId].toARGB32(),
          ),
        );
      }
      final localEntriesMap = <String, List<ExistingCalendarEventEntry>>{};
      if (!context.mounted) throw StateError('Cancelled');
      final rawCalendarEntries = await _calendarManager.listExisting(
        context.wrapper.accountUid,
        calendar.id,
      );
      for (final entry in rawCalendarEntries) {
        final groupId = entry.originalVisualId ?? entry.visualId;
        localEntriesMap.putIfAbsent(groupId, () => []).add(entry);
      }
      final toDelete = <ExistingCalendarEventEntry>[];
      final toInsert = <NewRecurringCalendarEventEntry>[];
      final timetableEntries = timetable.mapL(
        (e) => e.toNewRecurringCalendarEventEntry(
          context.wrapper.accountUid,
          calendar!.id,
          instanceDomain,
          address,
        ),
        true,
      );
      for (final remoteEntry in timetableEntries) {
        final baseId = remoteEntry.visualId;
        final localGroup = localEntriesMap.remove(baseId);
        if (localGroup == null) {
          toInsert.add(remoteEntry);
          continue;
        }
        final remoteIds = {
          remoteEntry.visualId,
          ...remoteEntry.exceptions.map((e) => e.visualId),
        };
        final localIds = localGroup.map((e) => e.visualId).toSet();
        if (!setEquals(remoteIds, localIds)) {
          toDelete.addAll(localGroup);
          toInsert.add(remoteEntry);
        }
      }
      for (final leftoverLocalGroup in localEntriesMap.values) {
        toDelete.addAll(leftoverLocalGroup);
      }
      try {
        if (!context.mounted) throw StateError('Cancelled');
        if (toDelete.isNotEmpty) {
          await _calendarManager.deleteExisting(toDelete);
        }
        if (toInsert.isNotEmpty) {
          await _calendarManager.insertNew(toInsert);
        }
      } catch (e, st) {
        logger.severe('Failed to update calendar', e, st);

        rethrow;
      }
    }

    return .new(resultType: .SUCCESS);
  }
}
