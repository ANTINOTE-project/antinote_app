import 'dart:io';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/data/protos/account.pb.dart';

import '../../pigeon_posts/native_login.g.dart';
import 'base.dart';

class NativeAccountStorage implements AccountStorage {
  static final _receiver = NativeLoginManager.createWithNativeInteropApi();
  static final isActive = Platform.isAndroid;

  const NativeAccountStorage();

  @override
  Future<List<AntinoteAccount>> listAccounts() async =>
      (await _receiver.listAccounts()).mapL(
        (e) => AntinoteAccount.fromBuffer(e)..freeze(),
      );

  @override
  Future<AntinoteAccount?> borrowAccountWithCredentials(String uid) async {
    final res = await _receiver.getAccountWithCredentials(uid);
    if (res == null) return null;
    return AntinoteAccount.fromBuffer(res)..freeze();
  }

  @override
  Future<AntinoteAccount?> getAccount(String uid) async {
    final res = await _receiver.getAccount(uid);
    if (res == null) return null;
    return AntinoteAccount.fromBuffer(res)..freeze();
  }

  @override
  Future<AntinoteAccount?> getDefaultAccount() async {
    final res = await _receiver.getDefaultAccount();
    if (res == null) return null;
    return AntinoteAccount.fromBuffer(res)..freeze();
  }

  @override
  Future<void> setDefault(String? uid) => _receiver.setDefaultAccount(uid);

  @override
  Future<void> addAccount(AntinoteAccount account) =>
      _receiver.addAccount(account.writeToBuffer());

  @override
  Future<void> deleteAccount(String uid) => _receiver.deleteAccount(uid);

  @override
  Future<void> deleteAllAccounts() => _receiver.deleteAllAccounts();

  @override
  Future<void> updateAccount(AntinoteAccount newAccount, String uid) =>
      _receiver.updateAccount(newAccount.writeToBuffer(), uid);

  @override
  Future<bool> manuallySync(String uid) => _receiver.manuallySyncAccount(uid);
  @override
  Future<void> cancelManualSync(String uid) => _receiver.cancelManualSync(uid);

  @override
  Future<bool> getCalendarSyncState(String uid) =>
      _receiver.getCalendarSyncState(uid);

  @override
  Future<bool> setCalendarSyncState(String uid, bool value) =>
      _receiver.setCalendarSyncState(uid, value);
}
