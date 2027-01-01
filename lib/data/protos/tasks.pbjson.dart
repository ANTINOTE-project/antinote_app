// This is a generated file - do not edit.
//
// Generated from tasks.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use taskTypeDescriptor instead')
const TaskType$json = {
  '1': 'TaskType',
  '2': [
    {'1': 'SYNC_CALENDAR', '2': 0},
    {'1': 'SYNC_TIMETABLE_NOTIFICATIONS', '2': 1},
    {'1': 'SYNC_NEWS_NOTIFICATIONS', '2': 2},
    {'1': 'SYNC_DM_NOTIFICATIONS', '2': 3},
    {'1': 'SYNC_HOMEWORK_NOTIFICATIONS', '2': 4},
    {'1': 'SYNC_GRADE_NOTIFICATIONS', '2': 5},
    {'1': 'SYNC_MENU_NOTIFICATIONS', '2': 6},
    {'1': 'SET_HOMEWORK_STATE', '2': 7},
    {'1': 'SEND_REPLY', '2': 8},
    {'1': 'SCHEDULE_TASKS', '2': 9},
  ],
};

/// Descriptor for `TaskType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List taskTypeDescriptor = $convert.base64Decode(
    'CghUYXNrVHlwZRIRCg1TWU5DX0NBTEVOREFSEAASIAocU1lOQ19USU1FVEFCTEVfTk9USUZJQ0'
    'FUSU9OUxABEhsKF1NZTkNfTkVXU19OT1RJRklDQVRJT05TEAISGQoVU1lOQ19ETV9OT1RJRklD'
    'QVRJT05TEAMSHwobU1lOQ19IT01FV09SS19OT1RJRklDQVRJT05TEAQSHAoYU1lOQ19HUkFERV'
    '9OT1RJRklDQVRJT05TEAUSGwoXU1lOQ19NRU5VX05PVElGSUNBVElPTlMQBhIWChJTRVRfSE9N'
    'RVdPUktfU1RBVEUQBxIOCgpTRU5EX1JFUExZEAgSEgoOU0NIRURVTEVfVEFTS1MQCQ==');

@$core.Deprecated('Use taskRequestDescriptor instead')
const TaskRequest$json = {
  '1': 'TaskRequest',
  '2': [
    {
      '1': 'type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.antinote_app.TaskType',
      '10': 'type'
    },
    {
      '1': 'parameters',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Any',
      '10': 'parameters'
    },
    {
      '1': 'account_restriction',
      '3': 3,
      '4': 3,
      '5': 9,
      '10': 'accountRestriction'
    },
    {
      '1': 'per_account_time_restriction',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Duration',
      '10': 'perAccountTimeRestriction'
    },
  ],
  '3': [TaskRequest_Bundle$json],
};

@$core.Deprecated('Use taskRequestDescriptor instead')
const TaskRequest_Bundle$json = {
  '1': 'Bundle',
  '2': [
    {
      '1': 'requests',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.antinote_app.TaskRequest',
      '10': 'requests'
    },
  ],
};

/// Descriptor for `TaskRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskRequestDescriptor = $convert.base64Decode(
    'CgtUYXNrUmVxdWVzdBIqCgR0eXBlGAEgASgOMhYuYW50aW5vdGVfYXBwLlRhc2tUeXBlUgR0eX'
    'BlEjQKCnBhcmFtZXRlcnMYAiABKAsyFC5nb29nbGUucHJvdG9idWYuQW55UgpwYXJhbWV0ZXJz'
    'Ei8KE2FjY291bnRfcmVzdHJpY3Rpb24YAyADKAlSEmFjY291bnRSZXN0cmljdGlvbhJaChxwZX'
    'JfYWNjb3VudF90aW1lX3Jlc3RyaWN0aW9uGAQgASgLMhkuZ29vZ2xlLnByb3RvYnVmLkR1cmF0'
    'aW9uUhlwZXJBY2NvdW50VGltZVJlc3RyaWN0aW9uGj8KBkJ1bmRsZRI1CghyZXF1ZXN0cxgBIA'
    'MoCzIZLmFudGlub3RlX2FwcC5UYXNrUmVxdWVzdFIIcmVxdWVzdHM=');

@$core.Deprecated('Use homeworkStateTaskParametersDescriptor instead')
const HomeworkStateTaskParameters$json = {
  '1': 'HomeworkStateTaskParameters',
  '2': [
    {
      '1': 'homework_visual_id',
      '3': 1,
      '4': 1,
      '5': 9,
      '10': 'homeworkVisualId'
    },
    {'1': 'new_state', '3': 2, '4': 1, '5': 8, '10': 'newState'},
  ],
};

/// Descriptor for `HomeworkStateTaskParameters`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List homeworkStateTaskParametersDescriptor =
    $convert.base64Decode(
        'ChtIb21ld29ya1N0YXRlVGFza1BhcmFtZXRlcnMSLAoSaG9tZXdvcmtfdmlzdWFsX2lkGAEgAS'
        'gJUhBob21ld29ya1Zpc3VhbElkEhsKCW5ld19zdGF0ZRgCIAEoCFIIbmV3U3RhdGU=');

@$core.Deprecated('Use taskResponseDescriptor instead')
const TaskResponse$json = {
  '1': 'TaskResponse',
  '2': [
    {
      '1': 'result_type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.antinote_app.TaskResponse.Type',
      '10': 'resultType'
    },
    {
      '1': 'payload',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Any',
      '10': 'payload'
    },
  ],
  '3': [TaskResponse_Bundle$json, TaskResponse_ExceptionPayload$json],
  '4': [TaskResponse_Type$json],
};

@$core.Deprecated('Use taskResponseDescriptor instead')
const TaskResponse_Bundle$json = {
  '1': 'Bundle',
  '2': [
    {
      '1': 'responses',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.antinote_app.TaskResponse.Bundle.ResponsesEntry',
      '10': 'responses'
    },
  ],
  '3': [TaskResponse_Bundle_ResponsesEntry$json],
};

@$core.Deprecated('Use taskResponseDescriptor instead')
const TaskResponse_Bundle_ResponsesEntry$json = {
  '1': 'ResponsesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 4, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 12, '10': 'value'},
  ],
  '7': {'7': true},
};

@$core.Deprecated('Use taskResponseDescriptor instead')
const TaskResponse_ExceptionPayload$json = {
  '1': 'ExceptionPayload',
  '2': [
    {
      '1': 'error_type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.antinote_app.TaskResponse.ExceptionPayload.Type',
      '10': 'errorType'
    },
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
  ],
  '4': [TaskResponse_ExceptionPayload_Type$json],
};

@$core.Deprecated('Use taskResponseDescriptor instead')
const TaskResponse_ExceptionPayload_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'GENERIC', '2': 0},
    {'1': 'ACCOUNT_NOT_FOUND', '2': 1},
    {'1': 'COULD_NOT_LOAD_ACCOUNT', '2': 2},
    {'1': 'TASK_UNAVAILABLE', '2': 3},
    {'1': 'INVALID_PARAMETERS', '2': 4},
    {'1': 'TIMEOUT', '2': 5},
    {'1': 'INVALID_ENVIRONMENT', '2': 6},
  ],
};

@$core.Deprecated('Use taskResponseDescriptor instead')
const TaskResponse_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'FAILURE', '2': 0},
    {'1': 'NOOP', '2': 1},
    {'1': 'SUCCESS', '2': 2},
  ],
};

/// Descriptor for `TaskResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskResponseDescriptor = $convert.base64Decode(
    'CgxUYXNrUmVzcG9uc2USQAoLcmVzdWx0X3R5cGUYASABKA4yHy5hbnRpbm90ZV9hcHAuVGFza1'
    'Jlc3BvbnNlLlR5cGVSCnJlc3VsdFR5cGUSLgoHcGF5bG9hZBgCIAEoCzIULmdvb2dsZS5wcm90'
    'b2J1Zi5BbnlSB3BheWxvYWQalgEKBkJ1bmRsZRJOCglyZXNwb25zZXMYASADKAsyMC5hbnRpbm'
    '90ZV9hcHAuVGFza1Jlc3BvbnNlLkJ1bmRsZS5SZXNwb25zZXNFbnRyeVIJcmVzcG9uc2VzGjwK'
    'DlJlc3BvbnNlc0VudHJ5EhAKA2tleRgBIAEoBFIDa2V5EhQKBXZhbHVlGAIgASgMUgV2YWx1ZT'
    'oCOAEamgIKEEV4Y2VwdGlvblBheWxvYWQSTwoKZXJyb3JfdHlwZRgBIAEoDjIwLmFudGlub3Rl'
    'X2FwcC5UYXNrUmVzcG9uc2UuRXhjZXB0aW9uUGF5bG9hZC5UeXBlUgllcnJvclR5cGUSGAoHbW'
    'Vzc2FnZRgCIAEoCVIHbWVzc2FnZSKaAQoEVHlwZRILCgdHRU5FUklDEAASFQoRQUNDT1VOVF9O'
    'T1RfRk9VTkQQARIaChZDT1VMRF9OT1RfTE9BRF9BQ0NPVU5UEAISFAoQVEFTS19VTkFWQUlMQU'
    'JMRRADEhYKEklOVkFMSURfUEFSQU1FVEVSUxAEEgsKB1RJTUVPVVQQBRIXChNJTlZBTElEX0VO'
    'VklST05NRU5UEAYiKgoEVHlwZRILCgdGQUlMVVJFEAASCAoETk9PUBABEgsKB1NVQ0NFU1MQAg'
    '==');
