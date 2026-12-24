import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/data/data.dart';
import 'package:antinote_app/data/protos/tasks.pb.dart';
import 'package:antinote_app/data/src/accounts/registry.dart';
import 'package:antinote_app/data/src/background/polling_manager.dart';
import 'package:antinote_app/data/src/calendar/to_event.dart';
import 'package:antinote_app/data/src/pigeon_posts/native_background.g.dart';
import 'package:antinote_app/data/src/pigeon_posts/native_calendar.g.dart';
import 'package:antinote_app/data/src/session/wrapper.dart';
import 'package:antinote_app/data/src/settings/networking.dart';
import 'package:antinote_app/ui/l10n/app_localizations.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart'
    show debugPrint, debugPrintStack, setEquals;
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protobuf/well_known_types/google/protobuf/any.pb.dart';

part 'tasks/calendar.dart';
part 'tasks/homework_notifications.dart';

Future<void> backgroundEntrypoint() async {
  hierarchicalLoggingEnabled = true;
  BackgroundRequestManager.logger.level = .ALL;
  BackgroundRequestManager.logger.onRecord.listen((event) {
    debugPrint('SYNC: [${event.level.name}] ${event.message}');
    if (event.error != null) {
      debugPrintStack(
        stackTrace: event.stackTrace,
        label: event.error.toString(),
      );
    }
  });
  logger.level = .ALL;
  logger.onRecord.listen((event) {
    debugPrint('BACK/AN: [${event.level.name}] ${event.message}');
    if (event.error != null) {
      debugPrintStack(
        stackTrace: event.stackTrace,
        label: event.error.toString(),
      );
    }
  });

  await BackgroundRequestManager().initialize();
}

final NativeCalendarManager _calendarManager = .createWithNativeInteropApi();
// final FlutterLocalNotificationsPlugin _notificationPlugin = .new();

Future<BackgroundTaskResponse_Type?> checkPermission(
  Future<PermissionStatus> Function() getStatus,
  Future<PermissionStatus> Function() request,
  TaskMessageType missingMessage,
) async {
  final status = await getStatus();

  if (!status.isGranted) {
    final newStatus = status.isPermanentlyDenied ? status : await request();

    if (!newStatus.isGranted) {
      await BackgroundRequestManager.baseClient.displayMessage(missingMessage);
      return .FAILURE;
    }
  }

  return null;
}

final class BackgroundRequestManager extends BackgroundManager {
  static final logger = Logger('BackgroundManager');
  // The client number -1 is always available.
  static final baseClient = NativeBackgroundClient.createWithNativeInteropApi(
    messageChannelSuffix: '-1',
  );

  late final AccountRegistry registry;
  late final SyncPollingManager pollingManager;
  late final AppLocalizations l10n;

  Completer<bool>? _initializer;

  bool get initialized => _initializer?.isCompleted == true;

  Future<bool> initialize() async {
    if (_initializer != null) return await _initializer!.future;
    _initializer = Completer();

    try {
      final result = await _doInitialization();
      await baseClient.onReady(result);
      if (!result) {
        BackgroundManager.setUp(null);
      }
      _initializer!.complete(result);
      return result;
    } catch (e, st) {
      logger.severe('Failed to initialize background manager', e, st);
      if (!(_initializer?.isCompleted ?? true)) _initializer?.complete(false);
      return false;
    }
  }

  Future<bool> _doInitialization() async {
    WidgetsFlutterBinding.ensureInitialized();

    var settings = NetworkingSettings();
    if (!(await settings.initialize())) {
      logger.warning('Failed to initialize settings, recreating.');
      await settings.clear();

      settings = NetworkingSettings();
      final result = await settings.initialize();
      if (!result) {
        logger.severe(
          'Failed to initialize settings a second time. Aborting...',
        );
        return false;
      }
    }

    // Apparently we can't trust what's being said in the docs for the method...
    final parts = Intl.canonicalizedLocale(Platform.localeName).split('_');
    final locale = switch (parts) {
      [final lang, final script, final country, ...] when script.length == 4 =>
        Locale.fromSubtags(
          languageCode: lang,
          scriptCode: script,
          countryCode: country,
        ),
      [final lang, final country, ...] => Locale(lang, country),
      [final lang] => Locale(lang),
      _ => const Locale('en'),
    };
    l10n = lookupAppLocalizations(locale);
    await initializeDateFormatting(l10n.localeName);

    registry = AccountRegistry(
      storage: AccountStorage.create(ValueNotifier(null)),
      settings: settings,
    );

    pollingManager = SyncPollingManager(registry: registry);

    BackgroundManager.setUp(this);

    return true;
  }

  final Map<
    String,
    Queue<({int index, int client, BackgroundTaskRequest request})>
  >
  remainingTasks = {};
  final Set<String> activeRunners = {};

  @override
  Future<Map<String, List<int>>> runTasks(
    Map<int, Uint8List> requests,
    int client,
  ) async {
    if (_initializer != null && !(await _initializer!.future)) {
      throw StateError(
        'Tried to run background tasks but initialization failed.',
      );
    }
    if (!initialized) {
      throw StateError(
        'Tried to run background tasks but the manager is not initialized.',
      );
    }

    assert(
      registeredClients.contains(client),
      'Unregistered client requested for tasks to be done...',
    );

    final accounts = await registry.storage.listAccounts();
    final tr = <String, List<int>>{};

    reqLoop:
    for (final MapEntry(key: i, value: packet) in requests.entries) {
      final req = BackgroundTaskRequest.fromBuffer(packet);
      final List<AntinoteAccount> curAccounts;

      if (req.accountRestriction.isEmpty) {
        curAccounts = accounts.toList(growable: false);
        for (final acc in curAccounts) {
          tr[acc.uid] = (tr[acc.uid] ?? []) + [i];
        }
      } else {
        curAccounts = [];
        for (final candidateAccount in req.accountRestriction.toSet()) {
          final acc = accounts.firstWhereOrNull(
            (acc) => acc.uid == candidateAccount,
          );

          if (acc == null) {
            logger.warning(
              'Tried to run task for an account that does not exist:'
              ' $candidateAccount',
            );

            await _notifyTaskFinished(
              candidateAccount,
              client,
              i,
              BackgroundTask.failureResponseBuffer,
            );

            continue;
          }

          tr[acc.uid] = (tr[acc.uid] ?? []) + [i];
          curAccounts.add(acc);
        }
      }

      final hasLocalRunner = BackgroundTask.tasks.any(
        (localRunner) => localRunner.type == req.type,
      );
      if (!hasLocalRunner) {
        logger.warning('Tried to run unimplemented task ${req.type}.');

        for (final acc in curAccounts) {
          await _notifyTaskFinished(
            acc.uid,
            client,
            i,
            BackgroundTask.failureResponseBuffer,
          );
        }

        continue reqLoop;
      }

      for (final acc in curAccounts) {
        (remainingTasks[acc.uid] ??= Queue()).add((
          index: i,
          client: client,
          request: req,
        ));
        if (activeRunners.add(acc.uid)) {
          unawaited(taskRunner(acc));
        }
      }
    }

    logger.info('Scheduled the following: $tr');

    return tr;
  }

  Future<void> _notifyTaskFinished(
    String accountUid,
    int clientId,
    int index,
    Uint8List response,
  ) async {
    if (!registeredClients.contains(clientId)) {
      logger.info(
        'Client $clientId scheduled a task but was unregistered by the time it'
        ' was finished...',
      );
      return;
    }

    try {
      await NativeBackgroundClient.createWithNativeInteropApi(
        messageChannelSuffix: clientId.toString(),
      ).taskFinished(accountUid, index, response);
    } catch (e, st) {
      debugPrintStack(
        label:
            'Failed to send task finished message for $accountUid to client $clientId: $e',
        stackTrace: st,
      );
    }
  }

  Future<void> taskRunner(AntinoteAccount account) async {
    try {
      while (remainingTasks[account.uid]?.isNotEmpty ?? false) {
        final (index: i, client: client, request: req) =
            remainingTasks[account.uid]!.removeFirst();

        logger.info(
          'Starting executing task $i/${account.uid} for $client: ${req.type}',
        );

        final timeoutCompleter = Completer<void>();

        try {
          final newAccount = await registry.storage.getAccount(account.uid);
          if (newAccount == null) {
            throw ConcurrentModificationError(
              'Account got deleted while a background task was being ran.',
            );
          }
          account = newAccount;

          final localRunner = BackgroundTask.tasks.firstWhere(
            (localRunner) => localRunner.type == req.type,
            orElse: () => throw UnimplementedError(
              'Tried to run unimplemented task ${req.type}.',
            ),
          );

          final loadResult = await registry.loadAccount(
            account.uid,
            pick: false,
          );
          if (!loadResult) {
            throw Exception(
              'Could not load the account (is account secured:'
              ' ${account.storeSecurely})',
            );
          }
          final wrapper = registry.specificSession(account.uid)!;

          final data = account.taskData[req.type.value];
          final cache = data == null ? null : localRunner.getCache(data);

          final isAvailable = await wrapper.runTask(
            callback: (session) =>
                localRunner.isAvailable(account, session, cache),
            storage: registry.storage,
            options: registry.settings.sessionOptions,
          );
          if (!isAvailable) {
            throw Exception(
              'The task ${req.type} is unavailable for this account.',
            );
          }

          final baseRun = localRunner.run(
            .new(
              registry: registry,
              wrapper: wrapper,
              cache: cache,
              l10n: l10n,
              cancellationSignal: timeoutCompleter,
            ),
          );

          final Duration timeout = req.hasPerAccountTimeRestriction()
              ? req.perAccountTimeRestriction.toDart()
              : const .new(minutes: 3);

          final result = await baseRun.timeout(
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

              return BackgroundTask.noopResponse;
            },
          );

          if (!timeoutCompleter.isCompleted) {
            timeoutCompleter.complete();
          }

          logger.info('Task $i/${account.uid} (${req.type}) finished: $result');

          await _notifyTaskFinished(
            account.uid,
            client,
            i,
            result.writeToBuffer(),
          );
        } catch (e, st) {
          if (!timeoutCompleter.isCompleted) timeoutCompleter.complete();

          if (e is IOException ||
              e is TimeoutException ||
              e is SessionException) {
            debugPrintStack(
              label:
                  'The conditions are not met to continue doing tasks, skipping: $e',
              stackTrace: st,
            );

            await _notifyTaskFinished(
              account.uid,
              client,
              i,
              BackgroundTask.noopResponseBuffer,
            );

            continue;
          }

          debugPrintStack(
            label: 'Error while running a task: $e',
            stackTrace: st,
          );

          await _notifyTaskFinished(
            account.uid,
            client,
            i,
            BackgroundTask.failureResponseBuffer,
          );
        }
      }
    } finally {
      activeRunners.remove(account.uid);
      if (remainingTasks[account.uid]?.isEmpty ?? false) {
        remainingTasks.remove(account.uid);
      }
    }
  }

  final Set<int> registeredClients = {};
  int clientCounter = 0;

  @override
  Future<int?> registerClient() async {
    if (!((await _initializer?.future) ?? false)) return null;
    final client = clientCounter++;
    registeredClients.add(client);
    return client;
  }

  @override
  void unregisterClient(int client) {
    registeredClients.remove(client);

    if (registeredClients.isEmpty) {
      unawaited(baseClient.killRunner());
    }
  }
}

final class const TaskContext<C extends GeneratedMessage>({
  required final AccountRegistry registry,
  required final SessionWrapper wrapper,
  required final C? cache,
  required final AppLocalizations l10n,
  required final Completer<void> _cancellationSignal,
}) {
  bool get mounted => !_cancellationSignal.isCompleted;
}

@optionalTypeArgs
sealed class const BackgroundTask<C extends GeneratedMessage>() {
  /// The tasks that are registered.
  static const tasks = <BackgroundTask>[
    CalendarTask.instance,
    HomeworkNotificationsTask.instance,
  ];

  static final failureResponse = BackgroundTaskResponse(resultType: .FAILURE);
  static final failureResponseBuffer = failureResponse.writeToBuffer();

  static final noopResponse = BackgroundTaskResponse(resultType: .NOOP);
  static final noopResponseBuffer = noopResponse.writeToBuffer();

  /// The type of background task.
  BackgroundTaskType get type;

  /// Returns the default cache for the task (if there is one).
  C? get defaultCache;

  /// Unpacks the base any value into the cache type (if there is one).
  C? unpack(Any base);

  /// Packs the cache into an [Any] message.
  Any? pack(C? cache) => cache == null ? null : Any.pack(cache);

  C? getCache(BackgroundTaskData data) =>
      data.hasCache() ? unpack(data.cache) : defaultCache;

  /// Say whether the task can be run with this account/session configuration.
  ///
  /// We only give the raw account and session to speed up this checking
  /// progress. (This is why the method is synchronous)
  bool isAvailable(AntinoteAccount account, RemoteSession session, C? cache);

  /// Performs the actions this task is made for.
  Future<BackgroundTaskResponse> run(TaskContext context);
}

extension CacheAccess on BackgroundTaskData {
  BackgroundTaskData updateCache<C extends GeneratedMessage>({
    required C? Function(BackgroundTaskData data) getCache,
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
    required C? Function(BackgroundTaskData data) getCache,
  }) {
    return getCache(this);
  }
}
