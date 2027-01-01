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

import 'package:protobuf/protobuf.dart' as $pb;

class TaskType extends $pb.ProtobufEnum {
  /// Used to sync the events of an account to the device calendar. No parameters are required.
  static const TaskType SYNC_CALENDAR =
      TaskType._(0, _omitEnumNames ? '' : 'SYNC_CALENDAR');

  /// Used to send notifications when events are updated for the day in the timetable. No parameters
  /// are required.
  static const TaskType SYNC_TIMETABLE_NOTIFICATIONS =
      TaskType._(1, _omitEnumNames ? '' : 'SYNC_TIMETABLE_NOTIFICATIONS');

  /// Used to send notifications for received news. No parameters are required.
  static const TaskType SYNC_NEWS_NOTIFICATIONS =
      TaskType._(2, _omitEnumNames ? '' : 'SYNC_NEWS_NOTIFICATIONS');

  /// Used to send notifications for received DMs. No parameters are required.
  static const TaskType SYNC_DM_NOTIFICATIONS =
      TaskType._(3, _omitEnumNames ? '' : 'SYNC_DM_NOTIFICATIONS');

  /// Used to send notifications for upcoming homework. No parameters are required.
  static const TaskType SYNC_HOMEWORK_NOTIFICATIONS =
      TaskType._(4, _omitEnumNames ? '' : 'SYNC_HOMEWORK_NOTIFICATIONS');

  /// Used to send notifications for new grades publication. No parameters are required.
  static const TaskType SYNC_GRADE_NOTIFICATIONS =
      TaskType._(5, _omitEnumNames ? '' : 'SYNC_GRADE_NOTIFICATIONS');

  /// Used to send a notification for today's menu. No parameters are required.
  static const TaskType SYNC_MENU_NOTIFICATIONS =
      TaskType._(6, _omitEnumNames ? '' : 'SYNC_MENU_NOTIFICATIONS');

  /// Used to update the state of a homework. An attached [HomeworkStateTaskParameters] is required
  /// to perform a request.
  static const TaskType SET_HOMEWORK_STATE =
      TaskType._(7, _omitEnumNames ? '' : 'SET_HOMEWORK_STATE');

  /// Used to reply to someone through a DM. An attached [MessageReplyTaskParameters] is required to
  /// perform a request.
  static const TaskType SEND_REPLY =
      TaskType._(8, _omitEnumNames ? '' : 'SEND_REPLY');

  /// Used to periodically choose when to run sync tasks in the background for the user. No
  /// parameters are required.
  static const TaskType SCHEDULE_TASKS =
      TaskType._(9, _omitEnumNames ? '' : 'SCHEDULE_TASKS');

  static const $core.List<TaskType> values = <TaskType>[
    SYNC_CALENDAR,
    SYNC_TIMETABLE_NOTIFICATIONS,
    SYNC_NEWS_NOTIFICATIONS,
    SYNC_DM_NOTIFICATIONS,
    SYNC_HOMEWORK_NOTIFICATIONS,
    SYNC_GRADE_NOTIFICATIONS,
    SYNC_MENU_NOTIFICATIONS,
    SET_HOMEWORK_STATE,
    SEND_REPLY,
    SCHEDULE_TASKS,
  ];

  static final $core.List<TaskType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 9);
  static TaskType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TaskType._(super.value, super.name);
}

class TaskResponse_Type extends $pb.ProtobufEnum {
  /// The task couldn't complete, manual user action is required to fix the issue.
  static const TaskResponse_Type FAILURE =
      TaskResponse_Type._(0, _omitEnumNames ? '' : 'FAILURE');

  /// The task couldn't run normally because of other factors such as being offline, timing out,
  /// being killed by system... It is recommended for the task to be run again when the conditions
  /// improve.
  static const TaskResponse_Type NOOP =
      TaskResponse_Type._(1, _omitEnumNames ? '' : 'NOOP');

  /// The task was executed successfully.
  static const TaskResponse_Type SUCCESS =
      TaskResponse_Type._(2, _omitEnumNames ? '' : 'SUCCESS');

  static const $core.List<TaskResponse_Type> values = <TaskResponse_Type>[
    FAILURE,
    NOOP,
    SUCCESS,
  ];

  static final $core.List<TaskResponse_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static TaskResponse_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TaskResponse_Type._(super.value, super.name);
}

class TaskResponse_ExceptionPayload_Type extends $pb.ProtobufEnum {
  static const TaskResponse_ExceptionPayload_Type GENERIC =
      TaskResponse_ExceptionPayload_Type._(0, _omitEnumNames ? '' : 'GENERIC');
  static const TaskResponse_ExceptionPayload_Type ACCOUNT_NOT_FOUND =
      TaskResponse_ExceptionPayload_Type._(
          1, _omitEnumNames ? '' : 'ACCOUNT_NOT_FOUND');
  static const TaskResponse_ExceptionPayload_Type COULD_NOT_LOAD_ACCOUNT =
      TaskResponse_ExceptionPayload_Type._(
          2, _omitEnumNames ? '' : 'COULD_NOT_LOAD_ACCOUNT');
  static const TaskResponse_ExceptionPayload_Type TASK_UNAVAILABLE =
      TaskResponse_ExceptionPayload_Type._(
          3, _omitEnumNames ? '' : 'TASK_UNAVAILABLE');
  static const TaskResponse_ExceptionPayload_Type INVALID_PARAMETERS =
      TaskResponse_ExceptionPayload_Type._(
          4, _omitEnumNames ? '' : 'INVALID_PARAMETERS');
  static const TaskResponse_ExceptionPayload_Type TIMEOUT =
      TaskResponse_ExceptionPayload_Type._(5, _omitEnumNames ? '' : 'TIMEOUT');
  static const TaskResponse_ExceptionPayload_Type INVALID_ENVIRONMENT =
      TaskResponse_ExceptionPayload_Type._(
          6, _omitEnumNames ? '' : 'INVALID_ENVIRONMENT');

  static const $core.List<TaskResponse_ExceptionPayload_Type> values =
      <TaskResponse_ExceptionPayload_Type>[
    GENERIC,
    ACCOUNT_NOT_FOUND,
    COULD_NOT_LOAD_ACCOUNT,
    TASK_UNAVAILABLE,
    INVALID_PARAMETERS,
    TIMEOUT,
    INVALID_ENVIRONMENT,
  ];

  static final $core.List<TaskResponse_ExceptionPayload_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static TaskResponse_ExceptionPayload_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TaskResponse_ExceptionPayload_Type._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
