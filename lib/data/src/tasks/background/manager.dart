import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:typed_data';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/data/data.dart';
import 'package:antinote_app/data/protos/tasks.pb.dart';
import 'package:antinote_app/data/src/accounts/registry.dart';
import 'package:antinote_app/data/src/pigeon_posts/native_tasks.g.dart';
import 'package:antinote_app/data/src/settings/networking.dart';
import 'package:antinote_app/data/src/tasks/background/polling_manager.dart';
import 'package:antinote_app/ui/l10n/app_localizations.dart';
import 'package:collection/collection.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:protobuf/well_known_types/google/protobuf/any.pb.dart';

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

final class BackgroundRequestManager extends BackgroundManager {
  static final logger = Logger('BackgroundManager');
  final nativeManager = NativeBackgroundManager.createWithNativeInteropApi();
  final nativeBridge = NativeTaskBridge.createWithNativeInteropApi();

  late final AccountRegistry registry;
  late final BackgroundPollingManager pollingManager;
  late final AppLocalizations l10n;

  Completer<bool>? _initializer;

  bool get initialized => _initializer?.isCompleted == true;

  Future<bool> initialize() async {
    if (_initializer != null) return await _initializer!.future;
    _initializer = Completer();

    try {
      final result = await _doInitialization();
      await nativeManager.onReady(result);
      if (!result) {
        BackgroundManager.setUp(null);
      }
      _initializer!.complete(result);
      return result;
    } catch (e, st) {
      logger.severe('Failed to initialize tasks manager', e, st);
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

    pollingManager = BackgroundPollingManager(registry: registry);

    BackgroundManager.setUp(this);

    return true;
  }

  final Map<String, Queue<({int index, int client, TaskRequest request})>>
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
      final req = TaskRequest.fromBuffer(packet);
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
            await _notifyTaskFinished(
              candidateAccount,
              client,
              i,
              RegisteredTask.createFailure(
                .ACCOUNT_NOT_FOUND,
                'Tried to run a task for an account that does not exist:'
                ' $candidateAccount',
              ).writeToBuffer(),
            );

            continue;
          }

          tr[acc.uid] = (tr[acc.uid] ?? []) + [i];
          curAccounts.add(acc);
        }
      }

      final hasLocalRunner = RegisteredTask.tasks.any(
        (localRunner) => localRunner.type == req.type,
      );
      if (!hasLocalRunner) {
        logger.warning('Tried to run unimplemented task ${req.type}.');

        for (final acc in curAccounts) {
          await _notifyTaskFinished(
            acc.uid,
            client,
            i,
            RegisteredTask.createFailure(
              .TASK_UNAVAILABLE,
              'Tried to run unimplemented task ${req.type}.',
            ).writeToBuffer(),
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

        try {
          final task = RegisteredTask.tasks.firstWhere(
            (task) => task.type == req.type,
            orElse: () => throw UnimplementedError(
              'Tried to run unimplemented task ${req.type}.',
            ),
          );

          final result = await RegisteredTask.executeTask(
            accountUid: account.uid,
            registry: registry,
            l10n: l10n,
            task: task,
            parameters: req.hasParameters()
                ? task.unpackParameters(req.parameters)
                : null,
            timeout: req.hasPerAccountTimeRestriction()
                ? req.perAccountTimeRestriction.toDart()
                : const .new(minutes: 3),
          );

          await _notifyTaskFinished(
            account.uid,
            client,
            i,
            result.writeToBuffer(),
          );
        } catch (e, st) {
          debugPrintStack(
            label: 'Uncaught error while running a task: $e',
            stackTrace: st,
          );

          await _notifyTaskFinished(
            account.uid,
            client,
            i,
            TaskResponse(
              resultType: .FAILURE,
              payload: Any.pack(
                TaskResponse_ExceptionPayload(
                  message: '$e\n$st',
                  errorType: .GENERIC,
                ),
              ),
            ).writeToBuffer(),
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
      unawaited(nativeManager.killRunner());
    }
  }
}
