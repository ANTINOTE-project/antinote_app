part of '../background_manager.dart';

typedef HomeworkCache = BackgroundTaskData_NotificationCache;

final class const HomeworkNotificationsTask()
    extends BackgroundTask<HomeworkCache> {
  static const instance = HomeworkNotificationsTask();

  @override
  BackgroundTaskType get type => .SYNC_HOMEWORK_NOTIFICATIONS;

  @override
  HomeworkCache? get defaultCache => .new(enabled: false);

  @override
  HomeworkCache? unpack(Any base) =>
      base.unpackInto(HomeworkCache.getDefault());

  @override
  bool isAvailable(
    AntinoteAccount account,
    RemoteSession session,
    HomeworkCache? cache,
  ) =>
      session.user.hasAccessToTab(NotebookSection.homework.pageId) &&
      cache?.enabled == true;

  @override
  Future<BackgroundTaskResponse> run(TaskContext context) {
    // TODO: implement run
    throw UnimplementedError();
  }
}

// typedef _NotificationTypeFetchResult<T extends VisualIdMixin> =
//     Map<UserResource, List<T>>;
//
// typedef _NotificationFetchResult =
//     Map<SyncTaskData_Notification_EntryType, _NotificationTypeFetchResult>;
//
// typedef _NotificationExistingEntryData =
//     Map<SyncTaskData_Notification_EntryType, Map<List<int>, List<List<int>>>>;
//
// extension EntryTypeAvailability on SyncTaskData_Notification_EntryType {
//   bool available(RemoteSession session) {
//     return switch (this) {
//       .INFORMATION => session.user.hasAccessToTab(NewsPageAccessor.pageId),
//       .DISCUSSION => session.user.hasAccessToTab(DiscussionPageAccessor.pageId),
//       .HOMEWORK => session.user.hasAccessToTab(NotebookSection.homework.pageId),
//       .GRADE => session.user.hasAccessToTab(LatestGradesPageAccessor.pageId),
//       .MENU => session.user.hasAccessToTab(MenuPageAccessor.pageId),
//
//       _ => throw UnimplementedError('Unknown entry type: $name ($value)'),
//     };
//   }
// }
//
// Future<TaskReturnData> _syncNotifications(
//   AccountRegistry registry,
//   SessionWrapper wrapper,
//   SyncTaskData_Notification rawData,
// ) async {
//   final data = rawData.deepCopy();
//
//   final errorResp = await checkPermission(
//     () => Permission.notification.status,
//     Permission.notification.request,
//     .missingNotificationPermission,
//   );
//   if (errorResp != null) return .new(response: errorResp);
//
//   final (
//     _NotificationFetchResult entries,
//     List<UserResource> resources,
//   ) = await wrapper.runTask(
//     callback: (session) async {
//       _NotificationFetchResult result = {};
//
//       final enabledEntries = data.enabledTypes.toSet();
//       for (final entryType in enabledEntries) {
//         if (!entryType.available(session)) {
//           data.enabledTypes.removeWhere((element) => element == entryType);
//           continue;
//         }
//
//         final _NotificationTypeFetchResult entryResult = {
//           for (final resource in session.user.requestableResources)
//             resource: [],
//         };
//         switch (entryType) {
//           case SyncTaskData_Notification_EntryType.DISCUSSION:
//             for (final resource in session.user.requestableResources) {
//               session.changeUserResource(resource);
//
//               final page = await session.access(
//                 const DiscussionPageAccessor(
//                   showRead: true,
//                   withMessages: false,
//                 ),
//               );
//
//               entryResult[resource]!.addAll(page.discussions);
//             }
//             break;
//           case SyncTaskData_Notification_EntryType.GRADE:
//             for (final resource in session.user.requestableResources) {
//               session.changeUserResource(resource);
//               final page = await session.access(
//                 LatestGradesPageAccessor(
//                   period:
//                       resource.tabsForPeriods
//                           .firstWhere(
//                             (element) =>
//                                 element.location ==
//                                 LatestGradesPageAccessor.pageId,
//                           )
//                           .defaultPeriod ??
//                       session.instance.defaultPeriod(
//                         DateTime.now().toDay(true),
//                       ),
//                 ),
//               );
//
//               entryResult[resource]!.addAll(page.exams);
//             }
//             break;
//           case SyncTaskData_Notification_EntryType.HOMEWORK:
//             for (final resource in session.user.requestableResources) {
//               session.changeUserResource(resource);
//               final startDay = (session.instance.demoDateTime ?? DateTime.now())
//                   .subtract(const .new(days: 2 * DateTime.daysPerWeek))
//                   .toDay(true);
//               final endDay = startDay
//                   .add(const .new(days: 5 * DateTime.daysPerWeek))
//                   .toDay();
//               final range = DateRange(start: startDay, end: endDay);
//               final baseWeekNumber = session.instance.getWeekNumberForDate(
//                 startDay,
//               );
//               final endWeekNumber = session.instance.getWeekNumberForDate(
//                 endDay,
//               );
//
//               final page = await session.access(
//                 NotebookPageAccessor(
//                   section: .homework,
//                   weeks: {
//                     for (int i = baseWeekNumber; i <= endWeekNumber; i++)
//                       max(
//                         min(
//                           i,
//                           session.instance.getWeekNumberForDate(
//                             session.instance.lastDate,
//                           ),
//                         ),
//                         session.instance.firstWeekNumber,
//                       ),
//                   },
//                 ),
//               );
//
//               entryResult[resource]!.addAll(
//                 (page.homeworkSet?.homeworks ?? []).where(
//                   (element) => range.contains(element.deadlineDate),
//                 ),
//               );
//             }
//             break;
//           case SyncTaskData_Notification_EntryType.INFORMATION:
//             for (final resource in session.user.requestableResources) {
//               session.changeUserResource(resource);
//               final page = await session.access(
//                 const NewsPageAccessor.defaultMode(),
//               );
//
//               for (final collection in page.collections) {
//                 entryResult[resource]!.addAll(collection.news);
//               }
//             }
//             break;
//           case SyncTaskData_Notification_EntryType.MENU:
//             session.changeUserResource(session.rootResource);
//             final page = await session.access(
//               MenuPageAccessor(date: DateTime.now().toDay(true)),
//             );
//
//             for (final resource in session.user.requestableResources) {
//               entryResult[resource]!.add(page);
//             }
//             break;
//         }
//
//         result[entryType] = entryResult;
//       }
//
//       return (result, session.user.requestableResources);
//     },
//     storage: registry.storage,
//     options: registry.settings.sessionOptions,
//     debugLabel: 'Run background notification task',
//     retry: true,
//   );
//
//   final cachedResources = {
//     for (final resource in resources) resource.visualIdBytes: resource,
//   };
//
//   final _NotificationExistingEntryData existingEntries = {};
//   for (final existingEntry in data.entries) {
//     if (!existingEntries.containsKey(existingEntry.type)) {
//       existingEntries[existingEntry.type] = {};
//     }
//
//     final resource = cachedResources[existingEntry.resourceVisualId];
//     if (resource == null) continue;
//
//     if (!existingEntries[existingEntry.type]!.containsKey(
//       existingEntry.resourceVisualId,
//     )) {
//       existingEntries[existingEntry.type]![existingEntry.resourceVisualId] = [];
//     }
//
//     existingEntries[existingEntry.type]![existingEntry.resourceVisualId]!.add(
//       existingEntry.visualId,
//     );
//   }
//
//   for (final MapEntry(key: entryType, value: values) in entries.entries) {
//     final existingValues = existingEntries[entryType];
//
//     for (final MapEntry(key: resource, value: curEntries) in values.entries) {
//       final resourceVisualId = resource.visualIdBytes;
//
//       final alreadyFetched =
//           existingValues != null &&
//           existingValues.containsKey(resourceVisualId);
//       if (!alreadyFetched) {
//         BackgroundRequestManager.logger.info(
//           'Values were never fetched for resource ${resourceVisualId.toHex()}/$entryType',
//         );
//       }
//       final existingIds = existingValues?[resourceVisualId] ?? <String>[];
//
//       // We do not save actual data about the old entries, so we can't have a
//       // useful list of deleted entries for now...
//       final rawNewEntries = curEntries.where(
//         (element) => !existingIds.contains(element.visualId),
//       );
//
//       for (final newEntry in rawNewEntries) {
//         data.entries.add(
//           .new(
//             type: entryType,
//             resourceVisualId: resourceVisualId,
//             visualId: newEntry.visualIdBytes,
//           ),
//         );
//       }
//
//       // We skip to not blast the user with notifications for things they
//       // probably already saw.
//       if (!alreadyFetched && !kDebugMode) continue;
//
//       // TODO IMPORTANT : Add to keep.xml within the raw directory in android
//       //  the notification icon drawings so that R8 includes them.
//       switch (entryType) {
//         case .DISCUSSION:
//           // TODO: Handle this case.
//           break;
//         case .GRADE:
//           // TODO: Handle this case.
//           break;
//         case .HOMEWORK:
//           final newEntries = rawNewEntries.cast<Homework>().toList(
//             growable: false,
//           );
//
//           BackgroundRequestManager.logger.info(
//             'Posting ${newEntries.length} for homeworks',
//           );
//
//           await _notifyHomeworks(newEntries);
//
//           break;
//         case .INFORMATION:
//           // TODO: Handle this case.
//           break;
//         case .MENU:
//           // TODO: Handle this case.
//           break;
//       }
//     }
//   }
//
//   return .new(
//     response: .new(result: .success),
//     newData: Any.pack(data, typeUrlPrefix: typePrefix),
//   );
// }
//
// const _homeworksChannel = 'fr.antinote.app.homeworks';
//
// Future<void> _notifyHomeworks(List<Homework> homeworks) async {
//   final [localeCode, countryCode] = Intl.canonicalizedLocale(
//     Platform.localeName,
//   ).split('_');
//   final l10n = lookupAppLocalizations(Locale(localeCode, countryCode));
//   await initializeDateFormatting(l10n.localeName);
//
//   Map<Date, List<Homework>> triagedHomeworks = {};
//
//   for (final homework in homeworks) {
//     triagedHomeworks[homework.deadlineDate] =
//         (triagedHomeworks[homework.deadlineDate] ?? <Homework>[])
//           ..add(homework);
//   }
//
//   final toRetire = <(int, String)>[];
//
//   for (final MapEntry(key: date, value: curHomeworks)
//       in triagedHomeworks.entries) {
//     int remainingDays = date.difference(DateTime.now().toDay(true)).inDays;
//
//     Importance importance = switch (true) {
//       _ when remainingDays <= 0 => .max,
//       _ when remainingDays == 1 => .high,
//
//       _ => .defaultImportance,
//     };
//
//     int toDo = 0;
//     int posted = 0;
//
//     for (final homework in curHomeworks) {
//       if (!homework.isDone) toDo += 1;
//       final id = homework.visualId;
//
//       // We post every homework that's not marked as done and we actively remove
//       // past homework that's completed.
//
//       if (remainingDays <= 0 && homework.isDone) {
//         toRetire.add((0, id));
//         continue;
//       }
//
//       if (homework.isDone) continue;
//
//       final homeworksChannel = AndroidNotificationDetails(
//         _homeworksChannel,
//         l10n.homeworks,
//         subText: l10n.given(homework.givenDate),
//         channelDescription: l10n.homeworksNotificationDescription,
//         tag: id,
//         icon: 'rounded_task_24',
//         color: Color(homework.backgroundColor),
//         onlyAlertOnce: true,
//         colorized: true,
//         groupKey: date.toIso8601String(),
//         category: .reminder,
//         importance: importance,
//
//         when: homework.deadlineDate.millisecondsSinceEpoch,
//         styleInformation: const DefaultStyleInformation(true, false),
//         actions: [
//           if (homework.isDone)
//             .new(
//               'mark_not_done',
//               l10n.homeworkNotDoneStudent,
//               cancelNotification: false,
//             )
//           else
//             .new(
//               'mark_done',
//               l10n.homeworkDoneStudent,
//               cancelNotification: false,
//             ),
//         ],
//       );
//       final notificationDetails = NotificationDetails(
//         android: homeworksChannel,
//       );
//
//       await _notificationPlugin.show(
//         id: 0,
//         title: homework.subject.name!,
//         body: homework.description,
//         notificationDetails: notificationDetails,
//         payload: id,
//       );
//
//       posted += 1;
//     }
//
//     if (posted <= 1) continue;
//
//     final summaryNotificationDetails = AndroidNotificationDetails(
//       _homeworksChannel,
//       l10n.homeworks,
//       subText: '${curHomeworks.length - toDo}/${curHomeworks.length}',
//       when: date.millisecondsSinceEpoch,
//       channelDescription: l10n.homeworksNotificationDescription,
//       groupKey: date.toIso8601String(),
//       tag: date.toIso8601String(),
//       setAsGroupSummary: true,
//       progress: curHomeworks.length - toDo,
//       maxProgress: curHomeworks.length,
//       icon: 'rounded_task_24',
//
//       importance: importance,
//     );
//
//     // TODO: add localization
//     await _notificationPlugin.show(
//       id: 1,
//       title:
//           'You have ${curHomeworks.length} homeworks due for ${date.asRelativeDateL10n(l10n)}',
//       body: '$toDo of which are yet to be done',
//       notificationDetails: .new(android: summaryNotificationDetails),
//     );
//   }
//
//   if (toRetire.isEmpty) return;
//
//   final curNotifications = await _notificationPlugin.getActiveNotifications();
//   for (final (id, tag) in toRetire) {
//     if (!curNotifications.any(
//       (element) => element.id == id && element.tag == tag,
//     )) {
//       continue;
//     }
//
//     await _notificationPlugin.cancel(id: id, tag: tag);
//   }
// }
