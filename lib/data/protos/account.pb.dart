// This is a generated file - do not edit.
//
// Generated from account.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/any.pb.dart' as $1;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as $0;

import 'tasks.pbenum.dart' as $2;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class TaskData_NotificationCache_ItemEntry_EmptyMetadata
    extends $pb.GeneratedMessage {
  factory TaskData_NotificationCache_ItemEntry_EmptyMetadata() => create();

  TaskData_NotificationCache_ItemEntry_EmptyMetadata._();

  factory TaskData_NotificationCache_ItemEntry_EmptyMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TaskData_NotificationCache_ItemEntry_EmptyMetadata.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'TaskData.NotificationCache.ItemEntry.EmptyMetadata',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskData_NotificationCache_ItemEntry_EmptyMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskData_NotificationCache_ItemEntry_EmptyMetadata copyWith(
          void Function(TaskData_NotificationCache_ItemEntry_EmptyMetadata)
              updates) =>
      super.copyWith((message) => updates(
              message as TaskData_NotificationCache_ItemEntry_EmptyMetadata))
          as TaskData_NotificationCache_ItemEntry_EmptyMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TaskData_NotificationCache_ItemEntry_EmptyMetadata create() =>
      TaskData_NotificationCache_ItemEntry_EmptyMetadata._();
  @$core.override
  TaskData_NotificationCache_ItemEntry_EmptyMetadata createEmptyInstance() =>
      create();
  @$core.pragma('dart2js:noInline')
  static TaskData_NotificationCache_ItemEntry_EmptyMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          TaskData_NotificationCache_ItemEntry_EmptyMetadata>(create);
  static TaskData_NotificationCache_ItemEntry_EmptyMetadata? _defaultInstance;
}

class TaskData_NotificationCache_ItemEntry extends $pb.GeneratedMessage {
  factory TaskData_NotificationCache_ItemEntry({
    $core.List<$core.int>? visualId,
    $1.Any? metadata,
  }) {
    final result = create();
    if (visualId != null) result.visualId = visualId;
    if (metadata != null) result.metadata = metadata;
    return result;
  }

  TaskData_NotificationCache_ItemEntry._();

  factory TaskData_NotificationCache_ItemEntry.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TaskData_NotificationCache_ItemEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskData.NotificationCache.ItemEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'visualId', $pb.PbFieldType.OY)
    ..aOM<$1.Any>(2, _omitFieldNames ? '' : 'metadata',
        subBuilder: $1.Any.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskData_NotificationCache_ItemEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskData_NotificationCache_ItemEntry copyWith(
          void Function(TaskData_NotificationCache_ItemEntry) updates) =>
      super.copyWith((message) =>
              updates(message as TaskData_NotificationCache_ItemEntry))
          as TaskData_NotificationCache_ItemEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TaskData_NotificationCache_ItemEntry create() =>
      TaskData_NotificationCache_ItemEntry._();
  @$core.override
  TaskData_NotificationCache_ItemEntry createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TaskData_NotificationCache_ItemEntry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          TaskData_NotificationCache_ItemEntry>(create);
  static TaskData_NotificationCache_ItemEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get visualId => $_getN(0);
  @$pb.TagNumber(1)
  set visualId($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVisualId() => $_has(0);
  @$pb.TagNumber(1)
  void clearVisualId() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.Any get metadata => $_getN(1);
  @$pb.TagNumber(2)
  set metadata($1.Any value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMetadata() => $_has(1);
  @$pb.TagNumber(2)
  void clearMetadata() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.Any ensureMetadata() => $_ensure(1);
}

class TaskData_NotificationCache_ResourceEntry extends $pb.GeneratedMessage {
  factory TaskData_NotificationCache_ResourceEntry({
    $core.List<$core.int>? resourceVisualId,
    $core.Iterable<TaskData_NotificationCache_ItemEntry>? items,
  }) {
    final result = create();
    if (resourceVisualId != null) result.resourceVisualId = resourceVisualId;
    if (items != null) result.items.addAll(items);
    return result;
  }

  TaskData_NotificationCache_ResourceEntry._();

  factory TaskData_NotificationCache_ResourceEntry.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TaskData_NotificationCache_ResourceEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskData.NotificationCache.ResourceEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'resourceVisualId', $pb.PbFieldType.OY)
    ..pPM<TaskData_NotificationCache_ItemEntry>(
        2, _omitFieldNames ? '' : 'items',
        subBuilder: TaskData_NotificationCache_ItemEntry.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskData_NotificationCache_ResourceEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskData_NotificationCache_ResourceEntry copyWith(
          void Function(TaskData_NotificationCache_ResourceEntry) updates) =>
      super.copyWith((message) =>
              updates(message as TaskData_NotificationCache_ResourceEntry))
          as TaskData_NotificationCache_ResourceEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TaskData_NotificationCache_ResourceEntry create() =>
      TaskData_NotificationCache_ResourceEntry._();
  @$core.override
  TaskData_NotificationCache_ResourceEntry createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TaskData_NotificationCache_ResourceEntry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
          TaskData_NotificationCache_ResourceEntry>(create);
  static TaskData_NotificationCache_ResourceEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get resourceVisualId => $_getN(0);
  @$pb.TagNumber(1)
  set resourceVisualId($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasResourceVisualId() => $_has(0);
  @$pb.TagNumber(1)
  void clearResourceVisualId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<TaskData_NotificationCache_ItemEntry> get items => $_getList(1);
}

/// The shared cache object for tasks that send notifications.
class TaskData_NotificationCache extends $pb.GeneratedMessage {
  factory TaskData_NotificationCache({
    $core.bool? enabled,
    $core.Iterable<TaskData_NotificationCache_ResourceEntry>? entries,
  }) {
    final result = create();
    if (enabled != null) result.enabled = enabled;
    if (entries != null) result.entries.addAll(entries);
    return result;
  }

  TaskData_NotificationCache._();

  factory TaskData_NotificationCache.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TaskData_NotificationCache.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskData.NotificationCache',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..pPM<TaskData_NotificationCache_ResourceEntry>(
        2, _omitFieldNames ? '' : 'entries',
        subBuilder: TaskData_NotificationCache_ResourceEntry.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskData_NotificationCache clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskData_NotificationCache copyWith(
          void Function(TaskData_NotificationCache) updates) =>
      super.copyWith(
              (message) => updates(message as TaskData_NotificationCache))
          as TaskData_NotificationCache;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TaskData_NotificationCache create() => TaskData_NotificationCache._();
  @$core.override
  TaskData_NotificationCache createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TaskData_NotificationCache getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TaskData_NotificationCache>(create);
  static TaskData_NotificationCache? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<TaskData_NotificationCache_ResourceEntry> get entries =>
      $_getList(1);
}

class TaskData extends $pb.GeneratedMessage {
  factory TaskData({
    $2.TaskType? type,
    $0.Timestamp? lastSuccess,
    $1.Any? cache,
  }) {
    final result = create();
    if (type != null) result.type = type;
    if (lastSuccess != null) result.lastSuccess = lastSuccess;
    if (cache != null) result.cache = cache;
    return result;
  }

  TaskData._();

  factory TaskData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TaskData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskData',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..aE<$2.TaskType>(1, _omitFieldNames ? '' : 'type',
        enumValues: $2.TaskType.values)
    ..aOM<$0.Timestamp>(2, _omitFieldNames ? '' : 'lastSuccess',
        subBuilder: $0.Timestamp.create)
    ..aOM<$1.Any>(4, _omitFieldNames ? '' : 'cache', subBuilder: $1.Any.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskData clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskData copyWith(void Function(TaskData) updates) =>
      super.copyWith((message) => updates(message as TaskData)) as TaskData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TaskData create() => TaskData._();
  @$core.override
  TaskData createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TaskData getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TaskData>(create);
  static TaskData? _defaultInstance;

  /// The type of sync task this message annotates.
  @$pb.TagNumber(1)
  $2.TaskType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type($2.TaskType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  /// The last time this task was successfully completed.
  @$pb.TagNumber(2)
  $0.Timestamp get lastSuccess => $_getN(1);
  @$pb.TagNumber(2)
  set lastSuccess($0.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLastSuccess() => $_has(1);
  @$pb.TagNumber(2)
  void clearLastSuccess() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Timestamp ensureLastSuccess() => $_ensure(1);

  /// This is used to store additional data that is specific to the task type.
  @$pb.TagNumber(4)
  $1.Any get cache => $_getN(2);
  @$pb.TagNumber(4)
  set cache($1.Any value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasCache() => $_has(2);
  @$pb.TagNumber(4)
  void clearCache() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Any ensureCache() => $_ensure(2);
}

class EncryptedCredentials extends $pb.GeneratedMessage {
  factory EncryptedCredentials({
    $core.List<$core.int>? credentialData,
    $core.List<$core.int>? credentialIv,
    $core.List<$core.int>? dekData,
    $core.List<$core.int>? dekIv,
  }) {
    final result = create();
    if (credentialData != null) result.credentialData = credentialData;
    if (credentialIv != null) result.credentialIv = credentialIv;
    if (dekData != null) result.dekData = dekData;
    if (dekIv != null) result.dekIv = dekIv;
    return result;
  }

  EncryptedCredentials._();

  factory EncryptedCredentials.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory EncryptedCredentials.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EncryptedCredentials',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'credentialData', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'credentialIv', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'dekData', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'dekIv', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EncryptedCredentials clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EncryptedCredentials copyWith(void Function(EncryptedCredentials) updates) =>
      super.copyWith((message) => updates(message as EncryptedCredentials))
          as EncryptedCredentials;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EncryptedCredentials create() => EncryptedCredentials._();
  @$core.override
  EncryptedCredentials createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static EncryptedCredentials getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EncryptedCredentials>(create);
  static EncryptedCredentials? _defaultInstance;

  /// The token that's used to login.
  @$pb.TagNumber(1)
  $core.List<$core.int> get credentialData => $_getN(0);
  @$pb.TagNumber(1)
  set credentialData($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCredentialData() => $_has(0);
  @$pb.TagNumber(1)
  void clearCredentialData() => $_clearField(1);

  /// The IV that needs to be used to decrypt [credential_data].
  @$pb.TagNumber(2)
  $core.List<$core.int> get credentialIv => $_getN(1);
  @$pb.TagNumber(2)
  set credentialIv($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCredentialIv() => $_has(1);
  @$pb.TagNumber(2)
  void clearCredentialIv() => $_clearField(2);

  /// Needs to be decrypted to decrypt [credential_data] and [credential_iv]. We do this to ask the
  /// user for biometrics once upon login and being able to do multiple operations at once.
  @$pb.TagNumber(3)
  $core.List<$core.int> get dekData => $_getN(2);
  @$pb.TagNumber(3)
  set dekData($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDekData() => $_has(2);
  @$pb.TagNumber(3)
  void clearDekData() => $_clearField(3);

  /// IV used to decrypt [dek_data].
  @$pb.TagNumber(4)
  $core.List<$core.int> get dekIv => $_getN(3);
  @$pb.TagNumber(4)
  set dekIv($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDekIv() => $_has(3);
  @$pb.TagNumber(4)
  void clearDekIv() => $_clearField(4);
}

class AntinoteAccount extends $pb.GeneratedMessage {
  factory AntinoteAccount({
    $core.String? uid,
    $core.String? name,
    $core.String? username,
    $core.String? establishmentName,
    $core.String? baseUrl,
    $core.String? workspaceName,
    $1.Any? tokenCredentials,
    $core.bool? invalid,
    $core.bool? storeSecurely,
    $core.bool? isDemo,
    $core.Iterable<$core.MapEntry<$core.int, TaskData>>? taskData,
  }) {
    final result = create();
    if (uid != null) result.uid = uid;
    if (name != null) result.name = name;
    if (username != null) result.username = username;
    if (establishmentName != null) result.establishmentName = establishmentName;
    if (baseUrl != null) result.baseUrl = baseUrl;
    if (workspaceName != null) result.workspaceName = workspaceName;
    if (tokenCredentials != null) result.tokenCredentials = tokenCredentials;
    if (invalid != null) result.invalid = invalid;
    if (storeSecurely != null) result.storeSecurely = storeSecurely;
    if (isDemo != null) result.isDemo = isDemo;
    if (taskData != null) result.taskData.addEntries(taskData);
    return result;
  }

  AntinoteAccount._();

  factory AntinoteAccount.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AntinoteAccount.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AntinoteAccount',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'uid')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'username')
    ..aOS(4, _omitFieldNames ? '' : 'establishmentName')
    ..aOS(5, _omitFieldNames ? '' : 'baseUrl')
    ..aOS(6, _omitFieldNames ? '' : 'workspaceName')
    ..aOM<$1.Any>(7, _omitFieldNames ? '' : 'tokenCredentials',
        subBuilder: $1.Any.create)
    ..aOB(8, _omitFieldNames ? '' : 'invalid')
    ..aOB(9, _omitFieldNames ? '' : 'storeSecurely')
    ..aOB(13, _omitFieldNames ? '' : 'isDemo')
    ..m<$core.int, TaskData>(14, _omitFieldNames ? '' : 'taskData',
        entryClassName: 'AntinoteAccount.TaskDataEntry',
        keyFieldType: $pb.PbFieldType.OU3,
        valueFieldType: $pb.PbFieldType.OM,
        valueCreator: TaskData.create,
        valueDefaultOrMaker: TaskData.getDefault,
        packageName: const $pb.PackageName('antinote_app'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AntinoteAccount clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AntinoteAccount copyWith(void Function(AntinoteAccount) updates) =>
      super.copyWith((message) => updates(message as AntinoteAccount))
          as AntinoteAccount;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AntinoteAccount create() => AntinoteAccount._();
  @$core.override
  AntinoteAccount createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static AntinoteAccount getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AntinoteAccount>(create);
  static AntinoteAccount? _defaultInstance;

  /// An internal Unique IDentifier used as a primary key to reference accounts
  /// throughout the app.
  @$pb.TagNumber(1)
  $core.String get uid => $_getSZ(0);
  @$pb.TagNumber(1)
  set uid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUid() => $_clearField(1);

  /// The full name of the account holder.
  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  /// The username of the account.
  @$pb.TagNumber(3)
  $core.String get username => $_getSZ(2);
  @$pb.TagNumber(3)
  set username($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUsername() => $_has(2);
  @$pb.TagNumber(3)
  void clearUsername() => $_clearField(3);

  /// The name of the establishment for the account.
  @$pb.TagNumber(4)
  $core.String get establishmentName => $_getSZ(3);
  @$pb.TagNumber(4)
  set establishmentName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEstablishmentName() => $_has(3);
  @$pb.TagNumber(4)
  void clearEstablishmentName() => $_clearField(4);

  /// The base URL of the instance this points to.
  @$pb.TagNumber(5)
  $core.String get baseUrl => $_getSZ(4);
  @$pb.TagNumber(5)
  set baseUrl($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBaseUrl() => $_has(4);
  @$pb.TagNumber(5)
  void clearBaseUrl() => $_clearField(5);

  /// The display name of the workspace this account is linked to.
  @$pb.TagNumber(6)
  $core.String get workspaceName => $_getSZ(5);
  @$pb.TagNumber(6)
  set workspaceName($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasWorkspaceName() => $_has(5);
  @$pb.TagNumber(6)
  void clearWorkspaceName() => $_clearField(6);

  /// The actual identifiers for the account. Some information within it may be
  /// duplicated. If [store_securely] is [true], this will be [EncryptedCredentials].
  @$pb.TagNumber(7)
  $1.Any get tokenCredentials => $_getN(6);
  @$pb.TagNumber(7)
  set tokenCredentials($1.Any value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasTokenCredentials() => $_has(6);
  @$pb.TagNumber(7)
  void clearTokenCredentials() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Any ensureTokenCredentials() => $_ensure(6);

  /// Whether this account is determined to be defunct, and is blocked from ever
  /// being logged to when it is the [AccountRegistry.default_account_id].
  @$pb.TagNumber(8)
  $core.bool get invalid => $_getBF(7);
  @$pb.TagNumber(8)
  set invalid($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasInvalid() => $_has(7);
  @$pb.TagNumber(8)
  void clearInvalid() => $_clearField(8);

  /// Whether to store the account in the Keystore of the platform.
  @$pb.TagNumber(9)
  $core.bool get storeSecurely => $_getBF(8);
  @$pb.TagNumber(9)
  set storeSecurely($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasStoreSecurely() => $_has(8);
  @$pb.TagNumber(9)
  void clearStoreSecurely() => $_clearField(9);

  /// Whether the account is from a demo instance that does not store any data.
  @$pb.TagNumber(13)
  $core.bool get isDemo => $_getBF(9);
  @$pb.TagNumber(13)
  set isDemo($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(13)
  $core.bool hasIsDemo() => $_has(9);
  @$pb.TagNumber(13)
  void clearIsDemo() => $_clearField(13);

  /// Relevant task data. It contains cached data for the task types that need it.
  @$pb.TagNumber(14)
  $pb.PbMap<$core.int, TaskData> get taskData => $_getMap(10);
}

class SerializedAccountRegistry extends $pb.GeneratedMessage {
  factory SerializedAccountRegistry({
    $core.Iterable<AntinoteAccount>? accounts,
    $core.String? defaultAccountId,
  }) {
    final result = create();
    if (accounts != null) result.accounts.addAll(accounts);
    if (defaultAccountId != null) result.defaultAccountId = defaultAccountId;
    return result;
  }

  SerializedAccountRegistry._();

  factory SerializedAccountRegistry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SerializedAccountRegistry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SerializedAccountRegistry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..pPM<AntinoteAccount>(1, _omitFieldNames ? '' : 'accounts',
        subBuilder: AntinoteAccount.create)
    ..aOS(2, _omitFieldNames ? '' : 'defaultAccountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SerializedAccountRegistry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SerializedAccountRegistry copyWith(
          void Function(SerializedAccountRegistry) updates) =>
      super.copyWith((message) => updates(message as SerializedAccountRegistry))
          as SerializedAccountRegistry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SerializedAccountRegistry create() => SerializedAccountRegistry._();
  @$core.override
  SerializedAccountRegistry createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SerializedAccountRegistry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SerializedAccountRegistry>(create);
  static SerializedAccountRegistry? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AntinoteAccount> get accounts => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get defaultAccountId => $_getSZ(1);
  @$pb.TagNumber(2)
  set defaultAccountId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDefaultAccountId() => $_has(1);
  @$pb.TagNumber(2)
  void clearDefaultAccountId() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
