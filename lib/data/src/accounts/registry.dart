import 'dart:async';
import 'dart:io';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/data/src/accounts/storage/base.dart';
import 'package:antinote_app/data/src/pigeon_posts/native_session.g.dart';
import 'package:antinote_app/ui/features/auth/account_type.dart';
import 'package:antinote_app/ui/features/auth/accounts.dart';
import 'package:material_ui/material_ui.dart';

import '../session/wrapper.dart';
import '../settings/networking.dart';

final NativeSessionManager _sessionManager =
    NativeSessionManager.createWithNativeInteropApi();
final _nativeSessionManagerSupported = Platform.isAndroid;

final class AccountRegistry({
  required final AccountStorage _storage,
  required final NetworkingSettings settings,
}) {
  AccountStorage get storage => _storage;

  final Map<String, SessionWrapper> _sessions = {};

  SessionWrapper? get curSession =>
      _curAccount.value == null ? null : _sessions[_curAccount.value];

  SessionWrapper? specificSession(String accountUid) => _sessions[accountUid];

  final ValueNotifier<String?> _curAccount = ValueNotifier(null);

  ValueNotifier<String?> get curAccountListenable => _curAccount;

  AccountType? get curAccountType {
    final workspace =
        curSession?.unsafeSession?.instance.workspace.type ??
        curSession?.unsafeSession?.stack.temporaryWorkspace.type;

    return workspace == null ? null : AccountType.fromWorkspaceType(workspace);
  }

  String? get curAccountUid => _curAccount.value;

  bool get accountPicked => _curAccount.value != null;
  Completer<void>? pickLock;

  bool managesAccount(String accountUid) => _sessions.containsKey(accountUid);

  Future<void> ensureAccountPicked({required BuildContext context}) async {
    assert(
      context.mounted,
      'Tried to ensure the account is picked with an unmounted context',
    );

    if (pickLock != null) {
      await pickLock!.future;
    }

    pickLock = Completer();

    try {
      if (_curAccount.value != null) return;

      final defaultAccount = await _storage.getDefaultAccount();
      if (defaultAccount != null && !defaultAccount.invalid) {
        await loadAccount(defaultAccount.uid);
        return;
      }

      logger.info('Sent user to account pick screen');

      // This never returns until [accountPicked] is true.
      if (context.mounted) {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return const AccountsScreen();
            },
          ),
        );
      }

      assert(accountPicked);
    } finally {
      pickLock?.complete();
      pickLock = null;
    }
  }

  Future<bool> loadAccount(String accountUid, {bool pick = true}) async {
    if (pick) {
      _curAccount.value = accountUid;
    }
    final wrapper =
        specificSession(accountUid) ?? SessionWrapper(accountUid: accountUid);
    _sessions[accountUid] = wrapper;

    try {
      await wrapper.runTask(
        callback: (session) {
          logger.info(
            'Logged in to account $accountUid with session ID ${session.stack.sessionId}!',
          );
        },
        storage: _storage,
        options: settings.sessionOptions,
        channels: {},
        sendSession: false,
        debugLabel: 'Logging in to account $accountUid',
        retry: true,
      );

      if (_nativeSessionManagerSupported) {
        await _sessionManager.setCurrentAccountsListener(
          _sessions.keys.toList(growable: false),
        );
      }

      return true;
    } catch (e, st) {
      logger.severe('Failed to log in to newly loaded account', e, st);
      if (pick || _curAccount.value == accountUid) {
        _curAccount.value = null;
      }

      return false;
    }
  }

  void unpickAccount() => _curAccount.value = null;

  Future<bool> registerAccount(
    RegisterableAccount entry, {
    bool shouldPickAccount = true,
  }) async {
    try {
      await _storage.addAccount(entry.account);

      await entry.wrapper.tryRegisterSession();

      _sessions[entry.account.uid] = entry.wrapper;

      return await loadAccount(entry.account.uid, pick: shouldPickAccount);
    } catch (e, st) {
      logger.severe('Failed to register account to storage/manager', e, st);

      return false;
    }
  }

  Future<T> runTask<T>({
    required BuildContext context,
    required SessionTaskCallback<T> callback,
    Set<String> channels = const {'communication'},
    required String? debugLabel,
    bool retry = false,
    bool registerHook = false,
    String? forceAccountId,
  }) async {
    if (forceAccountId == null) {
      await ensureAccountPicked(context: context);
    } else {
      await loadAccount(forceAccountId, pick: false);
    }

    return runRawTask(
      callback: callback,
      channels: channels,
      debugLabel: debugLabel,
      retry: retry,
      registerHook: registerHook,
    );
  }

  /// Use [runTask] in most situations. using this is unsafe unless the
  /// situation ensures we have a valid and selected account.
  Future<T> runRawTask<T>({
    required SessionTaskCallback<T> callback,
    Set<String> channels = const {'communication'},
    required String? debugLabel,
    bool retry = false,
    bool registerHook = false,
    String? forceAccountId,
  }) async {
    return specificSession(forceAccountId ?? _curAccount.value!)!.runTask(
      callback: callback,
      channels: channels,
      debugLabel: debugLabel,
      storage: _storage,
      options: settings.sessionOptions,
      retry: retry,
      registerHook: registerHook,
    );
  }

  void unregisterHook(SessionTaskCallback callback) {
    for (final wrapper in _sessions.values) {
      wrapper.unregisterHook(callback);
    }
  }
}
