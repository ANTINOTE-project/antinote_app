part of '../tasks.dart';

typedef NotificationCache = TaskData_NotificationCache;

abstract class const NotificationTask<
  D extends VisualIdMixin,
  M extends GeneratedMessage
>() extends RegisteredTask<NotificationCache, Any> {
  @override
  NotificationCache? get defaultCache =>
      .new(enabled: false, entries: const .empty());

  @override
  NotificationCache? unpackCache(Any base) =>
      base.unpackInto(NotificationCache.create());

  @override
  Any? unpackParameters(Any base) => null;

  bool get perResource => true;

  FutureOr<Iterable<D>> fetchData(
    TaskContext<NotificationCache, Any> context,
    RemoteSession session,
  );

  M? createMetadata(
    TaskContext<NotificationCache, Any> context,
    M? prevMetadata,
    D? data,
  ) => null;
  M? get defaultMetadata => null;

  FutureOr<bool> updateItem(
    TaskContext<NotificationCache, Any> context,
    String key,
    M? prevMetadata,
    D? data,
    M? curMetadata,
  );

  @override
  Future<TaskResponse> run(TaskContext<NotificationCache, Any> context) async {
    if (context.cache?.enabled == false) {
      return RegisteredTask.createFailure(
        .GENERIC,
        'Notification task is disabled.',
      );
    }

    await context.bridge.initNotificationChannels(
      context.account.uid,
      context.account.name,
    );

    final errorResp = await checkPermission(
      () => Permission.notification.status,
      Permission.notification.request,
      .missingNotificationPermission,
      context.bridge,
    );
    if (errorResp != null) {
      return RegisteredTask.createFailure(
        .INVALID_ENVIRONMENT,
        'The notification permission is not granted.',
        resultType: errorResp,
      );
    }

    final (entryTypes, resources) = await context.wrapper.runTask(
      callback: (session) async {
        final tr = <UserResource, List<D>>{};
        for (final resource in session.user.requestableResources) {
          session.changeUserResource(resource);

          tr[resource] = (await fetchData(
            context,
            session,
          )).toList(growable: false);

          if (!perResource) break;
        }
        return (tr, session.user.requestableResources);
      },
      storage: context.registry.storage,
      options: context.registry.settings.sessionOptions,
      debugLabel: 'Fetch $type for tasks notifications',
    );

    for (final MapEntry(key: resource, value: items) in entryTypes.entries) {
      final Uint8List resourceVID = perResource
          ? resource.visualIdBytes
          : .new(0);
      final entry = context.cache?.entries.firstWhereOrNull(
        (entry) => listEquals(entry.resourceVisualId, resourceVID),
      );

      final int entryIndex;

      if (entry == null) {
        final TaskData_NotificationCache_ResourceEntry entry = .new(
          resourceVisualId: resourceVID,
          items: items.map<TaskData_NotificationCache_ItemEntry>((e) {
            final res = createMetadata(context, null, e);
            return .new(
              visualId: e.visualIdBytes,
              metadata: res == null ? null : Any.pack(res),
            );
          }),
        );

        if (context.cache != null) {
          context.cache!.entries.add(entry);
          entryIndex = context.cache!.entries.length - 1;
        } else {
          context.cache = .new(enabled: false, entries: [entry]);
          entryIndex = 0;
        }
      } else {
        entryIndex = context.cache!.entries.indexOf(entry);
      }

      final prev = {
        for (final item
            in entry?.items ?? <TaskData_NotificationCache_ItemEntry>[])
          item.visualId: item.hasMetadata()
              ? item.metadata.unpackInto(defaultMetadata!)
              : null,
      };
      final cur = {
        for (final item in items)
          item.visualIdBytes: (
            item,
            createMetadata(context, prev[item.visualIdBytes], item),
          ),
      };

      final newEntries = <TaskData_NotificationCache_ItemEntry>[];

      for (final key in prev.keys.toSet().union(cur.keys.toSet())) {
        final newMetadata = cur.containsKey(key)
            ? cur[key]?.$2
            : createMetadata(context, prev[key], null);

        final keep = await updateItem(
          context,
          base64Encode(key),
          prev[key],
          cur[key]?.$1,
          newMetadata,
        );
        if (keep) {
          newEntries.add(
            .new(
              visualId: key,
              metadata: newMetadata != null ? Any.pack(newMetadata) : null,
            ),
          );
        }
      }

      context.cache!.entries[entryIndex] = .new(
        resourceVisualId: resourceVID,
        items: newEntries,
      );
    }

    return .new(resultType: .SUCCESS);
  }
}
