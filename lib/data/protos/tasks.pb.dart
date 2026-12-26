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

class TaskRequest_Bundle extends $pb.GeneratedMessage {
  factory TaskRequest_Bundle({
    $core.Iterable<TaskRequest>? requests,
  }) {
    final result = create();
    if (requests != null) result.requests.addAll(requests);
    return result;
  }

  TaskRequest_Bundle._();

  factory TaskRequest_Bundle.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TaskRequest_Bundle.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskRequest.Bundle',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..pPM<TaskRequest>(1, _omitFieldNames ? '' : 'requests',
        subBuilder: TaskRequest.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskRequest_Bundle clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskRequest_Bundle copyWith(void Function(TaskRequest_Bundle) updates) =>
      super.copyWith((message) => updates(message as TaskRequest_Bundle))
          as TaskRequest_Bundle;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TaskRequest_Bundle create() => TaskRequest_Bundle._();
  @$core.override
  TaskRequest_Bundle createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TaskRequest_Bundle getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TaskRequest_Bundle>(create);
  static TaskRequest_Bundle? _defaultInstance;

  /// A chain of [TaskRequest]s.
  @$pb.TagNumber(1)
  $pb.PbList<TaskRequest> get requests => $_getList(0);
}

class TaskRequest extends $pb.GeneratedMessage {
  factory TaskRequest({
    TaskType? type,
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

  TaskRequest._();

  factory TaskRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TaskRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..aE<TaskType>(1, _omitFieldNames ? '' : 'type',
        enumValues: TaskType.values)
    ..aOM<$0.Any>(2, _omitFieldNames ? '' : 'parameters',
        subBuilder: $0.Any.create)
    ..pPS(3, _omitFieldNames ? '' : 'accountRestriction')
    ..aOM<$1.Duration>(4, _omitFieldNames ? '' : 'perAccountTimeRestriction',
        subBuilder: $1.Duration.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskRequest copyWith(void Function(TaskRequest) updates) =>
      super.copyWith((message) => updates(message as TaskRequest))
          as TaskRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TaskRequest create() => TaskRequest._();
  @$core.override
  TaskRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TaskRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TaskRequest>(create);
  static TaskRequest? _defaultInstance;

  /// The type of request to perform.
  @$pb.TagNumber(1)
  TaskType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(TaskType value) => $_setField(1, value);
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

/// Task parameters associated with [TaskType.SET_HOMEWORK_STATE].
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

class TaskResponse_Bundle extends $pb.GeneratedMessage {
  factory TaskResponse_Bundle({
    $core.Iterable<$core.MapEntry<$fixnum.Int64, $core.List<$core.int>>>?
        responses,
  }) {
    final result = create();
    if (responses != null) result.responses.addEntries(responses);
    return result;
  }

  TaskResponse_Bundle._();

  factory TaskResponse_Bundle.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TaskResponse_Bundle.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskResponse.Bundle',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..m<$fixnum.Int64, $core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'responses',
        entryClassName: 'TaskResponse.Bundle.ResponsesEntry',
        keyFieldType: $pb.PbFieldType.OU6,
        valueFieldType: $pb.PbFieldType.OY,
        packageName: const $pb.PackageName('antinote_app'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskResponse_Bundle clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskResponse_Bundle copyWith(void Function(TaskResponse_Bundle) updates) =>
      super.copyWith((message) => updates(message as TaskResponse_Bundle))
          as TaskResponse_Bundle;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TaskResponse_Bundle create() => TaskResponse_Bundle._();
  @$core.override
  TaskResponse_Bundle createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TaskResponse_Bundle getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TaskResponse_Bundle>(create);
  static TaskResponse_Bundle? _defaultInstance;

  /// A map of [TaskResponse] keyed by the index of the task in the request bundle.
  @$pb.TagNumber(1)
  $pb.PbMap<$fixnum.Int64, $core.List<$core.int>> get responses => $_getMap(0);
}

class TaskResponse_ExceptionPayload extends $pb.GeneratedMessage {
  factory TaskResponse_ExceptionPayload({
    TaskResponse_ExceptionPayload_Type? errorType,
    $core.String? message,
  }) {
    final result = create();
    if (errorType != null) result.errorType = errorType;
    if (message != null) result.message = message;
    return result;
  }

  TaskResponse_ExceptionPayload._();

  factory TaskResponse_ExceptionPayload.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TaskResponse_ExceptionPayload.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskResponse.ExceptionPayload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..aE<TaskResponse_ExceptionPayload_Type>(
        1, _omitFieldNames ? '' : 'errorType',
        enumValues: TaskResponse_ExceptionPayload_Type.values)
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskResponse_ExceptionPayload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskResponse_ExceptionPayload copyWith(
          void Function(TaskResponse_ExceptionPayload) updates) =>
      super.copyWith(
              (message) => updates(message as TaskResponse_ExceptionPayload))
          as TaskResponse_ExceptionPayload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TaskResponse_ExceptionPayload create() =>
      TaskResponse_ExceptionPayload._();
  @$core.override
  TaskResponse_ExceptionPayload createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TaskResponse_ExceptionPayload getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TaskResponse_ExceptionPayload>(create);
  static TaskResponse_ExceptionPayload? _defaultInstance;

  /// The general type of the error.
  @$pb.TagNumber(1)
  TaskResponse_ExceptionPayload_Type get errorType => $_getN(0);
  @$pb.TagNumber(1)
  set errorType(TaskResponse_ExceptionPayload_Type value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasErrorType() => $_has(0);
  @$pb.TagNumber(1)
  void clearErrorType() => $_clearField(1);

  /// The technical description of the exception.
  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => $_clearField(2);
}

class TaskResponse extends $pb.GeneratedMessage {
  factory TaskResponse({
    TaskResponse_Type? resultType,
    $0.Any? payload,
  }) {
    final result = create();
    if (resultType != null) result.resultType = resultType;
    if (payload != null) result.payload = payload;
    return result;
  }

  TaskResponse._();

  factory TaskResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TaskResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TaskResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..aE<TaskResponse_Type>(1, _omitFieldNames ? '' : 'resultType',
        enumValues: TaskResponse_Type.values)
    ..aOM<$0.Any>(2, _omitFieldNames ? '' : 'payload',
        subBuilder: $0.Any.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TaskResponse copyWith(void Function(TaskResponse) updates) =>
      super.copyWith((message) => updates(message as TaskResponse))
          as TaskResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TaskResponse create() => TaskResponse._();
  @$core.override
  TaskResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static TaskResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TaskResponse>(create);
  static TaskResponse? _defaultInstance;

  /// The type of result for the task.
  @$pb.TagNumber(1)
  TaskResponse_Type get resultType => $_getN(0);
  @$pb.TagNumber(1)
  set resultType(TaskResponse_Type value) => $_setField(1, value);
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
