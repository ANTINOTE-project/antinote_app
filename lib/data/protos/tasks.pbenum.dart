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

class BackgroundTaskType extends $pb.ProtobufEnum {
  /// Used to sync the events of an account to the device calendar. No parameters are required.
  static const BackgroundTaskType SYNC_CALENDAR =
      BackgroundTaskType._(0, _omitEnumNames ? '' : 'SYNC_CALENDAR');

  /// Used to send notifications when events are updated for the day in the timetable. No parameters
  /// are required.
  static const BackgroundTaskType SYNC_TIMETABLE_NOTIFICATIONS =
      BackgroundTaskType._(
          1, _omitEnumNames ? '' : 'SYNC_TIMETABLE_NOTIFICATIONS');

  /// Used to send notifications for received news. No parameters are required.
  static const BackgroundTaskType SYNC_NEWS_NOTIFICATIONS =
      BackgroundTaskType._(2, _omitEnumNames ? '' : 'SYNC_NEWS_NOTIFICATIONS');

  /// Used to send notifications for received DMs. No parameters are required.
  static const BackgroundTaskType SYNC_DM_NOTIFICATIONS =
      BackgroundTaskType._(3, _omitEnumNames ? '' : 'SYNC_DM_NOTIFICATIONS');

  /// Used to send notifications for upcoming homework. No parameters are required.
  static const BackgroundTaskType SYNC_HOMEWORK_NOTIFICATIONS =
      BackgroundTaskType._(
          4, _omitEnumNames ? '' : 'SYNC_HOMEWORK_NOTIFICATIONS');

  /// Used to send notifications for new grades publication. No parameters are required.
  static const BackgroundTaskType SYNC_GRADE_NOTIFICATIONS =
      BackgroundTaskType._(5, _omitEnumNames ? '' : 'SYNC_GRADE_NOTIFICATIONS');

  /// Used to send a notification for today's menu. No parameters are required.
  static const BackgroundTaskType SYNC_MENU_NOTIFICATIONS =
      BackgroundTaskType._(6, _omitEnumNames ? '' : 'SYNC_MENU_NOTIFICATIONS');

  /// Used to update the state of a homework. An attached [HomeworkStateTaskParameters] is required
  /// to perform a request.
  static const BackgroundTaskType SET_HOMEWORK_STATE =
      BackgroundTaskType._(7, _omitEnumNames ? '' : 'SET_HOMEWORK_STATE');

  /// Used to reply to someone through a DM. An attached [MessageReplyTaskParameters] is required to
  /// perform a request.
  static const BackgroundTaskType SEND_REPLY =
      BackgroundTaskType._(8, _omitEnumNames ? '' : 'SEND_REPLY');

  static const $core.List<BackgroundTaskType> values = <BackgroundTaskType>[
    SYNC_CALENDAR,
    SYNC_TIMETABLE_NOTIFICATIONS,
    SYNC_NEWS_NOTIFICATIONS,
    SYNC_DM_NOTIFICATIONS,
    SYNC_HOMEWORK_NOTIFICATIONS,
    SYNC_GRADE_NOTIFICATIONS,
    SYNC_MENU_NOTIFICATIONS,
    SET_HOMEWORK_STATE,
    SEND_REPLY,
  ];

  static final $core.List<BackgroundTaskType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 8);
  static BackgroundTaskType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BackgroundTaskType._(super.value, super.name);
}

class BackgroundTaskResponse_Type extends $pb.ProtobufEnum {
  /// The task couldn't complete, manual user action is required to fix the issue.
  static const BackgroundTaskResponse_Type FAILURE =
      BackgroundTaskResponse_Type._(0, _omitEnumNames ? '' : 'FAILURE');

  /// The task couldn't run normally because of other factors such as being offline, timing out,
  /// being killed by system... It is recommended for the task to be run again when the conditions
  /// improve.
  static const BackgroundTaskResponse_Type NOOP =
      BackgroundTaskResponse_Type._(1, _omitEnumNames ? '' : 'NOOP');

  /// The task was executed successfully.
  static const BackgroundTaskResponse_Type SUCCESS =
      BackgroundTaskResponse_Type._(2, _omitEnumNames ? '' : 'SUCCESS');

  static const $core.List<BackgroundTaskResponse_Type> values =
      <BackgroundTaskResponse_Type>[
    FAILURE,
    NOOP,
    SUCCESS,
  ];

  static final $core.List<BackgroundTaskResponse_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static BackgroundTaskResponse_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BackgroundTaskResponse_Type._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
