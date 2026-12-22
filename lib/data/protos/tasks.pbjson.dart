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

@$core.Deprecated('Use backgroundTaskTypeDescriptor instead')
const BackgroundTaskType$json = {
  '1': 'BackgroundTaskType',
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
  ],
};

/// Descriptor for `BackgroundTaskType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List backgroundTaskTypeDescriptor = $convert.base64Decode(
    'ChJCYWNrZ3JvdW5kVGFza1R5cGUSEQoNU1lOQ19DQUxFTkRBUhAAEiAKHFNZTkNfVElNRVRBQk'
    'xFX05PVElGSUNBVElPTlMQARIbChdTWU5DX05FV1NfTk9USUZJQ0FUSU9OUxACEhkKFVNZTkNf'
    'RE1fTk9USUZJQ0FUSU9OUxADEh8KG1NZTkNfSE9NRVdPUktfTk9USUZJQ0FUSU9OUxAEEhwKGF'
    'NZTkNfR1JBREVfTk9USUZJQ0FUSU9OUxAFEhsKF1NZTkNfTUVOVV9OT1RJRklDQVRJT05TEAYS'
    'FgoSU0VUX0hPTUVXT1JLX1NUQVRFEAcSDgoKU0VORF9SRVBMWRAI');

@$core.Deprecated('Use backgroundTaskRequestDescriptor instead')
const BackgroundTaskRequest$json = {
  '1': 'BackgroundTaskRequest',
  '2': [
    {
      '1': 'type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.antinote_app.BackgroundTaskType',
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
  '3': [BackgroundTaskRequest_Bundle$json],
};

@$core.Deprecated('Use backgroundTaskRequestDescriptor instead')
const BackgroundTaskRequest_Bundle$json = {
  '1': 'Bundle',
  '2': [
    {
      '1': 'requests',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.antinote_app.BackgroundTaskRequest',
      '10': 'requests'
    },
  ],
};

/// Descriptor for `BackgroundTaskRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backgroundTaskRequestDescriptor = $convert.base64Decode(
    'ChVCYWNrZ3JvdW5kVGFza1JlcXVlc3QSNAoEdHlwZRgBIAEoDjIgLmFudGlub3RlX2FwcC5CYW'
    'NrZ3JvdW5kVGFza1R5cGVSBHR5cGUSNAoKcGFyYW1ldGVycxgCIAEoCzIULmdvb2dsZS5wcm90'
    'b2J1Zi5BbnlSCnBhcmFtZXRlcnMSLwoTYWNjb3VudF9yZXN0cmljdGlvbhgDIAMoCVISYWNjb3'
    'VudFJlc3RyaWN0aW9uEloKHHBlcl9hY2NvdW50X3RpbWVfcmVzdHJpY3Rpb24YBCABKAsyGS5n'
    'b29nbGUucHJvdG9idWYuRHVyYXRpb25SGXBlckFjY291bnRUaW1lUmVzdHJpY3Rpb24aSQoGQn'
    'VuZGxlEj8KCHJlcXVlc3RzGAEgAygLMiMuYW50aW5vdGVfYXBwLkJhY2tncm91bmRUYXNrUmVx'
    'dWVzdFIIcmVxdWVzdHM=');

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

@$core.Deprecated('Use backgroundTaskResponseDescriptor instead')
const BackgroundTaskResponse$json = {
  '1': 'BackgroundTaskResponse',
  '2': [
    {
      '1': 'result_type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.antinote_app.BackgroundTaskResponse.Type',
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
  '3': [BackgroundTaskResponse_Bundle$json],
  '4': [BackgroundTaskResponse_Type$json],
};

@$core.Deprecated('Use backgroundTaskResponseDescriptor instead')
const BackgroundTaskResponse_Bundle$json = {
  '1': 'Bundle',
  '2': [
    {
      '1': 'responses',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.antinote_app.BackgroundTaskResponse.Bundle.ResponsesEntry',
      '10': 'responses'
    },
  ],
  '3': [BackgroundTaskResponse_Bundle_ResponsesEntry$json],
};

@$core.Deprecated('Use backgroundTaskResponseDescriptor instead')
const BackgroundTaskResponse_Bundle_ResponsesEntry$json = {
  '1': 'ResponsesEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 4, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 12, '10': 'value'},
  ],
  '7': {'7': true},
};

@$core.Deprecated('Use backgroundTaskResponseDescriptor instead')
const BackgroundTaskResponse_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'FAILURE', '2': 0},
    {'1': 'NOOP', '2': 1},
    {'1': 'SUCCESS', '2': 2},
  ],
};

/// Descriptor for `BackgroundTaskResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backgroundTaskResponseDescriptor = $convert.base64Decode(
    'ChZCYWNrZ3JvdW5kVGFza1Jlc3BvbnNlEkoKC3Jlc3VsdF90eXBlGAEgASgOMikuYW50aW5vdG'
    'VfYXBwLkJhY2tncm91bmRUYXNrUmVzcG9uc2UuVHlwZVIKcmVzdWx0VHlwZRIuCgdwYXlsb2Fk'
    'GAIgASgLMhQuZ29vZ2xlLnByb3RvYnVmLkFueVIHcGF5bG9hZBqgAQoGQnVuZGxlElgKCXJlc3'
    'BvbnNlcxgBIAMoCzI6LmFudGlub3RlX2FwcC5CYWNrZ3JvdW5kVGFza1Jlc3BvbnNlLkJ1bmRs'
    'ZS5SZXNwb25zZXNFbnRyeVIJcmVzcG9uc2VzGjwKDlJlc3BvbnNlc0VudHJ5EhAKA2tleRgBIA'
    'EoBFIDa2V5EhQKBXZhbHVlGAIgASgMUgV2YWx1ZToCOAEiKgoEVHlwZRILCgdGQUlMVVJFEAAS'
    'CAoETk9PUBABEgsKB1NVQ0NFU1MQAg==');
