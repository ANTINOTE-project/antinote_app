// This is a generated file - do not edit.
//
// Generated from tasks.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/any.pb.dart' as $0;
import 'package:protobuf/well_known_types/google/protobuf/duration.pb.dart'
    as $1;

import 'tasks.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'tasks.pbenum.dart';

class BackgroundTaskRequest_Bundle extends $pb.GeneratedMessage {
  factory BackgroundTaskRequest_Bundle({
    $core.Iterable<BackgroundTaskRequest>? requests,
  }) {
    final result = create();
    if (requests != null) result.requests.addAll(requests);
    return result;
  }

  BackgroundTaskRequest_Bundle._();

  factory BackgroundTaskRequest_Bundle.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BackgroundTaskRequest_Bundle.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackgroundTaskRequest.Bundle',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..pPM<BackgroundTaskRequest>(1, _omitFieldNames ? '' : 'requests',
        subBuilder: BackgroundTaskRequest.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskRequest_Bundle clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskRequest_Bundle copyWith(
          void Function(BackgroundTaskRequest_Bundle) updates) =>
      super.copyWith(
              (message) => updates(message as BackgroundTaskRequest_Bundle))
          as BackgroundTaskRequest_Bundle;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BackgroundTaskRequest_Bundle create() =>
      BackgroundTaskRequest_Bundle._();
  @$core.override
  BackgroundTaskRequest_Bundle createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BackgroundTaskRequest_Bundle getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackgroundTaskRequest_Bundle>(create);
  static BackgroundTaskRequest_Bundle? _defaultInstance;

  /// A chain of [BackgroundTaskRequest]s.
  @$pb.TagNumber(1)
  $pb.PbList<BackgroundTaskRequest> get requests => $_getList(0);
}

class BackgroundTaskRequest extends $pb.GeneratedMessage {
  factory BackgroundTaskRequest({
    BackgroundTaskType? type,
    $0.Any? parameters,
    $core.Iterable<$core.String>? accountRestriction,
    $1.Duration? perAccountTimeRestriction,
  }) {
    final result = create();
    if (type != null) result.type = type;
    if (parameters != null) result.parameters = parameters;
    if (accountRestriction != null)
      result.accountRestriction.addAll(accountRestriction);
    if (perAccountTimeRestriction != null)
      result.perAccountTimeRestriction = perAccountTimeRestriction;
    return result;
  }

  BackgroundTaskRequest._();

  factory BackgroundTaskRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BackgroundTaskRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackgroundTaskRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..aE<BackgroundTaskType>(1, _omitFieldNames ? '' : 'type',
        enumValues: BackgroundTaskType.values)
    ..aOM<$0.Any>(2, _omitFieldNames ? '' : 'parameters',
        subBuilder: $0.Any.create)
    ..pPS(3, _omitFieldNames ? '' : 'accountRestriction')
    ..aOM<$1.Duration>(4, _omitFieldNames ? '' : 'perAccountTimeRestriction',
        subBuilder: $1.Duration.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskRequest copyWith(
          void Function(BackgroundTaskRequest) updates) =>
      super.copyWith((message) => updates(message as BackgroundTaskRequest))
          as BackgroundTaskRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BackgroundTaskRequest create() => BackgroundTaskRequest._();
  @$core.override
  BackgroundTaskRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BackgroundTaskRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackgroundTaskRequest>(create);
  static BackgroundTaskRequest? _defaultInstance;

  /// The type of request to perform.
  @$pb.TagNumber(1)
  BackgroundTaskType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(BackgroundTaskType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  /// The parameters associated with the request type, if requested. A different object type is expected
  /// depending on the request type (check the enum documentation to know which to use).
  @$pb.TagNumber(2)
  $0.Any get parameters => $_getN(1);
  @$pb.TagNumber(2)
  set parameters($0.Any value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasParameters() => $_has(1);
  @$pb.TagNumber(2)
  void clearParameters() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Any ensureParameters() => $_ensure(1);

  /// If the length of the list is null, the task will be attempted on all accounts.
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get accountRestriction => $_getList(2);

  /// The duration during which the task runs for an account. The default is 3 minutes per account.
  @$pb.TagNumber(4)
  $1.Duration get perAccountTimeRestriction => $_getN(3);
  @$pb.TagNumber(4)
  set perAccountTimeRestriction($1.Duration value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPerAccountTimeRestriction() => $_has(3);
  @$pb.TagNumber(4)
  void clearPerAccountTimeRestriction() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Duration ensurePerAccountTimeRestriction() => $_ensure(3);
}

/// Task parameters associated with [BackgroundTaskType.SET_HOMEWORK_STATE].
class HomeworkStateTaskParameters extends $pb.GeneratedMessage {
  factory HomeworkStateTaskParameters({
    $core.String? homeworkVisualId,
    $core.bool? newState,
  }) {
    final result = create();
    if (homeworkVisualId != null) result.homeworkVisualId = homeworkVisualId;
    if (newState != null) result.newState = newState;
    return result;
  }

  HomeworkStateTaskParameters._();

  factory HomeworkStateTaskParameters.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HomeworkStateTaskParameters.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HomeworkStateTaskParameters',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'homeworkVisualId')
    ..aOB(2, _omitFieldNames ? '' : 'newState')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HomeworkStateTaskParameters clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HomeworkStateTaskParameters copyWith(
          void Function(HomeworkStateTaskParameters) updates) =>
      super.copyWith(
              (message) => updates(message as HomeworkStateTaskParameters))
          as HomeworkStateTaskParameters;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HomeworkStateTaskParameters create() =>
      HomeworkStateTaskParameters._();
  @$core.override
  HomeworkStateTaskParameters createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static HomeworkStateTaskParameters getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HomeworkStateTaskParameters>(create);
  static HomeworkStateTaskParameters? _defaultInstance;

  /// The visual ID of the homework whose state needs to be updated.
  @$pb.TagNumber(1)
  $core.String get homeworkVisualId => $_getSZ(0);
  @$pb.TagNumber(1)
  set homeworkVisualId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeworkVisualId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeworkVisualId() => $_clearField(1);

  /// The new state the homework needs to be set in.
  @$pb.TagNumber(2)
  $core.bool get newState => $_getBF(1);
  @$pb.TagNumber(2)
  set newState($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNewState() => $_has(1);
  @$pb.TagNumber(2)
  void clearNewState() => $_clearField(2);
}

class BackgroundTaskResponse_Bundle extends $pb.GeneratedMessage {
  factory BackgroundTaskResponse_Bundle({
    $core.Iterable<$core.MapEntry<$fixnum.Int64, $core.List<$core.int>>>?
        responses,
  }) {
    final result = create();
    if (responses != null) result.responses.addEntries(responses);
    return result;
  }

  BackgroundTaskResponse_Bundle._();

  factory BackgroundTaskResponse_Bundle.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BackgroundTaskResponse_Bundle.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackgroundTaskResponse.Bundle',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..m<$fixnum.Int64, $core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'responses',
        entryClassName: 'BackgroundTaskResponse.Bundle.ResponsesEntry',
        keyFieldType: $pb.PbFieldType.OU6,
        valueFieldType: $pb.PbFieldType.OY,
        packageName: const $pb.PackageName('antinote_app'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskResponse_Bundle clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskResponse_Bundle copyWith(
          void Function(BackgroundTaskResponse_Bundle) updates) =>
      super.copyWith(
              (message) => updates(message as BackgroundTaskResponse_Bundle))
          as BackgroundTaskResponse_Bundle;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BackgroundTaskResponse_Bundle create() =>
      BackgroundTaskResponse_Bundle._();
  @$core.override
  BackgroundTaskResponse_Bundle createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BackgroundTaskResponse_Bundle getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackgroundTaskResponse_Bundle>(create);
  static BackgroundTaskResponse_Bundle? _defaultInstance;

  /// A map of [BackgroundTaskResponse] keyed by the index of the task in the request bundle.
  @$pb.TagNumber(1)
  $pb.PbMap<$fixnum.Int64, $core.List<$core.int>> get responses => $_getMap(0);
}

class BackgroundTaskResponse extends $pb.GeneratedMessage {
  factory BackgroundTaskResponse({
    BackgroundTaskResponse_Type? resultType,
    $0.Any? payload,
  }) {
    final result = create();
    if (resultType != null) result.resultType = resultType;
    if (payload != null) result.payload = payload;
    return result;
  }

  BackgroundTaskResponse._();

  factory BackgroundTaskResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BackgroundTaskResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackgroundTaskResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..aE<BackgroundTaskResponse_Type>(1, _omitFieldNames ? '' : 'resultType',
        enumValues: BackgroundTaskResponse_Type.values)
    ..aOM<$0.Any>(2, _omitFieldNames ? '' : 'payload',
        subBuilder: $0.Any.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackgroundTaskResponse copyWith(
          void Function(BackgroundTaskResponse) updates) =>
      super.copyWith((message) => updates(message as BackgroundTaskResponse))
          as BackgroundTaskResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BackgroundTaskResponse create() => BackgroundTaskResponse._();
  @$core.override
  BackgroundTaskResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static BackgroundTaskResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackgroundTaskResponse>(create);
  static BackgroundTaskResponse? _defaultInstance;

  /// The type of result for the task.
  @$pb.TagNumber(1)
  BackgroundTaskResponse_Type get resultType => $_getN(0);
  @$pb.TagNumber(1)
  set resultType(BackgroundTaskResponse_Type value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasResultType() => $_has(0);
  @$pb.TagNumber(1)
  void clearResultType() => $_clearField(1);

  /// The response payload associated with the task. May be unset for certain task types and failed
  /// tasks.
  @$pb.TagNumber(2)
  $0.Any get payload => $_getN(1);
  @$pb.TagNumber(2)
  set payload($0.Any value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPayload() => $_has(1);
  @$pb.TagNumber(2)
  void clearPayload() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Any ensurePayload() => $_ensure(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
