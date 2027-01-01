import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/data/data.dart';
import 'package:antinote_app/data/protos/tasks.pb.dart';
import 'package:antinote_app/data/src/accounts/registry.dart';
import 'package:antinote_app/data/src/calendar/to_event.dart';
import 'package:antinote_app/data/src/pigeon_posts/native_calendar.g.dart';
import 'package:antinote_app/data/src/pigeon_posts/native_tasks.g.dart';
import 'package:antinote_app/data/src/session/wrapper.dart';
import 'package:antinote_app/data/src/state.dart';
import 'package:antinote_app/ui/features/timetable/events/block.dart';
import 'package:antinote_app/ui/l10n/app_localizations.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protobuf/well_known_types/google/protobuf/any.pb.dart';

part 'registered_tasks/calendar.dart';
part 'registered_tasks/notification.dart';
part 'registered_tasks/notifications/homework.dart';
part 'registered_tasks/scheduler.dart';

Future<TaskResponse_Type?> checkPermission(
  Future<PermissionStatus> Function() getStatus,
  Future<PermissionStatus> Function() request,
  TaskMessageType missingMessage,
  NativeTaskBridge bridge,
) async {
  final status = await getStatus();

  if (!status.isGranted) {
    final newStatus = status.isPermanentlyDenied ? status : await request();

    if (!newStatus.isGranted) {
      await bridge.displayMessage(missingMessage);
      return .FAILURE;
    }
  }

  return null;
}

final class TaskContext<
  C extends GeneratedMessage,
  P extends GeneratedMessage
>({
  required final AccountRegistry registry,
  required final AntinoteAccount account,
  required final SessionWrapper wrapper,
  required var C? cache,
  required final AppLocalizations l10n,
  required final Completer<void> _cancellationSignal,
  required final NativeTaskBridge bridge,
  required final P? params,
}) {
  bool get mounted => !_cancellationSignal.isCompleted;
}

sealed class const RegisteredTask<
  C extends GeneratedMessage,
  P extends GeneratedMessage
>() {
  /// The tasks that are registered.
  static const tasks = <RegisteredTask>[
    CalendarTask.instance,
    HomeworkNotificationsTask.instance,
    TaskScheduler.instance,
  ];

  static TaskResponse createFailure(
    TaskResponse_ExceptionPayload_Type type,
    String? message, {
    TaskResponse_Type resultType = .FAILURE,
  }) => .new(
    resultType: resultType,
    payload: .pack(
      TaskResponse_ExceptionPayload(errorType: type, message: message),
    ),
  );

  Future<TaskResponse> executeTask({
    required String accountUid,
    required AccountRegistry registry,
    required AppLocalizations l10n,
    required P? parameters,
    required Duration? timeout,
  }) async {
    final timeoutCompleter = Completer<void>();

    try {
      final account = await registry.storage.getAccount(accountUid);
      if (account == null) {
        return createFailure(
          .ACCOUNT_NOT_FOUND,
          'Could not find account with UID $accountUid to run the task.',
        );
      }

      final loadResult = await registry.loadAccount(accountUid, pick: false);
      if (!loadResult) {
        return createFailure(
          .COULD_NOT_LOAD_ACCOUNT,
          'Could not load the account. Secure account: ${account.storeSecurely}',
        );
      }

      final wrapper = registry.specificSession(accountUid)!;

      final data = account.taskData[type.value];
      final cache = data == null ? null : getCache(data);

      final isAvailable = await wrapper.runTask(
        callback: (session) =>
            this.isAvailable(account, registry, session, cache),
        storage: registry.storage,
        options: registry.settings.sessionOptions,
      );
      if (!isAvailable) {
        return createFailure(
          .TASK_UNAVAILABLE,
          'The task is unavailable for this account.',
        );
      }

      final runCtx = TaskContext<C, P>(
        registry: registry,
        wrapper: wrapper,
        account: account,
        cache: cache?.deepCopy(),
        l10n: l10n,
        cancellationSignal: timeoutCompleter,
        bridge: .createWithNativeInteropApi(),
        params: parameters,
      );
      final baseRun = run(runCtx);

      final result = timeout == null
          ? await baseRun
          : await baseRun.timeout(
              timeout,
              onTimeout: () async {
                if (!timeoutCompleter.isCompleted) {
                  timeoutCompleter.complete();
                }
                logger.info('The task timed-out...');

                unawaited(
                  baseRun.then<void>(
                    (_) {},
                    onError: (Object e, StackTrace st) {
                      logger.fine('Timed-out task later threw: $e', e, st);
                    },
                  ),
                );

                await baseRun
                    .then<void>((_) {}, onError: (_, _) {})
                    .timeout(const .new(milliseconds: 500), onTimeout: () {});

                return createFailure(
                  .TIMEOUT,
                  'The task timed out after ${timeout.inSeconds} seconds.',
                  resultType: .NOOP,
                );
              },
            );

      if (!timeoutCompleter.isCompleted) {
        timeoutCompleter.complete();
      }

      logger.info('Task $type for ${account.uid} finished: $result');

      final newAccount = account.rebuild((acc) {
        final newCache = runCtx.cache ?? defaultCache;
        if (data != null) {
          acc.taskData[type.value] = data.rebuild((newData) {
            newData.lastSuccess = .fromDateTime(.timestamp());
            if (newCache == null) {
              newData.clearCache();
            } else {
              newData.cache = Any.pack(newCache);
            }
          });
        } else {
          acc.taskData[type.value] = .new(
            type: type,
            lastSuccess: .fromDateTime(.timestamp()),
            cache: newCache == null ? null : Any.pack(newCache),
          );
        }
      });
      await registry.storage.updateAccount(newAccount, account.uid);

      return result;
    } catch (e, st) {
      if (!timeoutCompleter.isCompleted) timeoutCompleter.complete();

      if (e is IOException || e is TimeoutException || e is SessionException) {
        return createFailure(
          .INVALID_ENVIRONMENT,
          'The environment is not adequate to run tasks.',
          resultType: .NOOP,
        );
      }

      return createFailure(
        .GENERIC,
        'Error (${e.runtimeType}) while running task: $e\n$st',
      );
    }
  }

  static final noopResponse = TaskResponse(resultType: .NOOP);
  static final noopResponseBuffer = noopResponse.writeToBuffer();

  /// The type of task.
  TaskType get type;

  /// Returns the default cache for the task (if there is one).
  C? get defaultCache;

  /// Unpacks the base any value into the cache type (if there is one).
  C? unpackCache(Any base);

  /// Packs the cache into an [Any] message.
  Any? packCache(C? cache) => cache == null ? null : Any.pack(cache);

  C? getCache(TaskData data) =>
      data.hasCache() ? unpackCache(data.cache) : defaultCache;

  /// Unpacks the base any value into the parameters (if they exist).
  P? unpackParameters(Any base);

  /// Say whether the task can be run with this account/session configuration.
  ///
  /// We only give the raw account and session to speed up this checking
  /// progress. (This is why the method is synchronous)
  FutureOr<bool> isAvailable(
    AntinoteAccount account,
    AccountRegistry registry,
    RemoteSession session,
    C? cache,
  );

  /// Performs the actions this task is made for.
  Future<TaskResponse> run(TaskContext<C, P> context);
}

extension CacheAccess on TaskData {
  TaskData updateCache<C extends GeneratedMessage>({
    required C? Function(TaskData data) getCache,
    required C Function(C cache) transform,
  }) {
    final deserializedCache = getCache(this);

    // When [getCache] returns null, no cache is defined for the task...
    if (deserializedCache == null) return this;

    if (!isFrozen) {
      cache = Any.pack(transform(deserializedCache));

      return this;
    } else {
      return rebuild((btd) {
        btd.cache = Any.pack(transform(deserializedCache));
      });
    }
  }

  C? typedCache<C extends GeneratedMessage>({
    required C? Function(TaskData data) getCache,
  }) {
    return getCache(this);
  }
}
