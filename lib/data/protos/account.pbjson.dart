// This is a generated file - do not edit.
//
// Generated from account.proto.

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

@$core.Deprecated('Use taskDataDescriptor instead')
const TaskData$json = {
  '1': 'TaskData',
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
      '1': 'last_success',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'lastSuccess'
    },
    {
      '1': 'cache',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Any',
      '10': 'cache'
    },
  ],
  '3': [TaskData_NotificationCache$json],
};

@$core.Deprecated('Use taskDataDescriptor instead')
const TaskData_NotificationCache$json = {
  '1': 'NotificationCache',
  '2': [
    {'1': 'enabled', '3': 1, '4': 1, '5': 8, '10': 'enabled'},
    {
      '1': 'entries',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.antinote_app.TaskData.NotificationCache.ResourceEntry',
      '10': 'entries'
    },
  ],
  '3': [
    TaskData_NotificationCache_ItemEntry$json,
    TaskData_NotificationCache_ResourceEntry$json
  ],
};

@$core.Deprecated('Use taskDataDescriptor instead')
const TaskData_NotificationCache_ItemEntry$json = {
  '1': 'ItemEntry',
  '2': [
    {'1': 'visual_id', '3': 1, '4': 1, '5': 12, '10': 'visualId'},
    {
      '1': 'metadata',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Any',
      '10': 'metadata'
    },
  ],
  '3': [TaskData_NotificationCache_ItemEntry_EmptyMetadata$json],
};

@$core.Deprecated('Use taskDataDescriptor instead')
const TaskData_NotificationCache_ItemEntry_EmptyMetadata$json = {
  '1': 'EmptyMetadata',
};

@$core.Deprecated('Use taskDataDescriptor instead')
const TaskData_NotificationCache_ResourceEntry$json = {
  '1': 'ResourceEntry',
  '2': [
    {
      '1': 'resource_visual_id',
      '3': 1,
      '4': 1,
      '5': 12,
      '10': 'resourceVisualId'
    },
    {
      '1': 'items',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.antinote_app.TaskData.NotificationCache.ItemEntry',
      '10': 'items'
    },
  ],
};

/// Descriptor for `TaskData`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List taskDataDescriptor = $convert.base64Decode(
    'CghUYXNrRGF0YRIqCgR0eXBlGAEgASgOMhYuYW50aW5vdGVfYXBwLlRhc2tUeXBlUgR0eXBlEj'
    '0KDGxhc3Rfc3VjY2VzcxgCIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSC2xhc3RT'
    'dWNjZXNzEioKBWNhY2hlGAQgASgLMhQuZ29vZ2xlLnByb3RvYnVmLkFueVIFY2FjaGUa9gIKEU'
    '5vdGlmaWNhdGlvbkNhY2hlEhgKB2VuYWJsZWQYASABKAhSB2VuYWJsZWQSUAoHZW50cmllcxgC'
    'IAMoCzI2LmFudGlub3RlX2FwcC5UYXNrRGF0YS5Ob3RpZmljYXRpb25DYWNoZS5SZXNvdXJjZU'
    'VudHJ5UgdlbnRyaWVzGmsKCUl0ZW1FbnRyeRIbCgl2aXN1YWxfaWQYASABKAxSCHZpc3VhbElk'
    'EjAKCG1ldGFkYXRhGAIgASgLMhQuZ29vZ2xlLnByb3RvYnVmLkFueVIIbWV0YWRhdGEaDwoNRW'
    '1wdHlNZXRhZGF0YRqHAQoNUmVzb3VyY2VFbnRyeRIsChJyZXNvdXJjZV92aXN1YWxfaWQYASAB'
    'KAxSEHJlc291cmNlVmlzdWFsSWQSSAoFaXRlbXMYAiADKAsyMi5hbnRpbm90ZV9hcHAuVGFza0'
    'RhdGEuTm90aWZpY2F0aW9uQ2FjaGUuSXRlbUVudHJ5UgVpdGVtcw==');

@$core.Deprecated('Use encryptedCredentialsDescriptor instead')
const EncryptedCredentials$json = {
  '1': 'EncryptedCredentials',
  '2': [
    {'1': 'credential_data', '3': 1, '4': 1, '5': 12, '10': 'credentialData'},
    {'1': 'credential_iv', '3': 2, '4': 1, '5': 12, '10': 'credentialIv'},
    {'1': 'dek_data', '3': 3, '4': 1, '5': 12, '10': 'dekData'},
    {'1': 'dek_iv', '3': 4, '4': 1, '5': 12, '10': 'dekIv'},
  ],
};

/// Descriptor for `EncryptedCredentials`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List encryptedCredentialsDescriptor = $convert.base64Decode(
    'ChRFbmNyeXB0ZWRDcmVkZW50aWFscxInCg9jcmVkZW50aWFsX2RhdGEYASABKAxSDmNyZWRlbn'
    'RpYWxEYXRhEiMKDWNyZWRlbnRpYWxfaXYYAiABKAxSDGNyZWRlbnRpYWxJdhIZCghkZWtfZGF0'
    'YRgDIAEoDFIHZGVrRGF0YRIVCgZkZWtfaXYYBCABKAxSBWRla0l2');

@$core.Deprecated('Use antinoteAccountDescriptor instead')
const AntinoteAccount$json = {
  '1': 'AntinoteAccount',
  '2': [
    {'1': 'uid', '3': 1, '4': 1, '5': 9, '10': 'uid'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'username', '3': 3, '4': 1, '5': 9, '10': 'username'},
    {
      '1': 'establishment_name',
      '3': 4,
      '4': 1,
      '5': 9,
      '10': 'establishmentName'
    },
    {'1': 'base_url', '3': 5, '4': 1, '5': 9, '10': 'baseUrl'},
    {'1': 'workspace_name', '3': 6, '4': 1, '5': 9, '10': 'workspaceName'},
    {
      '1': 'token_credentials',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Any',
      '10': 'tokenCredentials'
    },
    {'1': 'invalid', '3': 8, '4': 1, '5': 8, '10': 'invalid'},
    {'1': 'store_securely', '3': 9, '4': 1, '5': 8, '10': 'storeSecurely'},
    {'1': 'is_demo', '3': 13, '4': 1, '5': 8, '10': 'isDemo'},
    {
      '1': 'task_data',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.antinote_app.AntinoteAccount.TaskDataEntry',
      '10': 'taskData'
    },
  ],
  '3': [AntinoteAccount_TaskDataEntry$json],
  '9': [
    {'1': 10, '2': 13},
  ],
};

@$core.Deprecated('Use antinoteAccountDescriptor instead')
const AntinoteAccount_TaskDataEntry$json = {
  '1': 'TaskDataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 13, '10': 'key'},
    {
      '1': 'value',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.antinote_app.TaskData',
      '10': 'value'
    },
  ],
  '7': {'7': true},
};

/// Descriptor for `AntinoteAccount`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List antinoteAccountDescriptor = $convert.base64Decode(
    'Cg9BbnRpbm90ZUFjY291bnQSEAoDdWlkGAEgASgJUgN1aWQSEgoEbmFtZRgCIAEoCVIEbmFtZR'
    'IaCgh1c2VybmFtZRgDIAEoCVIIdXNlcm5hbWUSLQoSZXN0YWJsaXNobWVudF9uYW1lGAQgASgJ'
    'UhFlc3RhYmxpc2htZW50TmFtZRIZCghiYXNlX3VybBgFIAEoCVIHYmFzZVVybBIlCg53b3Jrc3'
    'BhY2VfbmFtZRgGIAEoCVINd29ya3NwYWNlTmFtZRJBChF0b2tlbl9jcmVkZW50aWFscxgHIAEo'
    'CzIULmdvb2dsZS5wcm90b2J1Zi5BbnlSEHRva2VuQ3JlZGVudGlhbHMSGAoHaW52YWxpZBgIIA'
    'EoCFIHaW52YWxpZBIlCg5zdG9yZV9zZWN1cmVseRgJIAEoCFINc3RvcmVTZWN1cmVseRIXCgdp'
    'c19kZW1vGA0gASgIUgZpc0RlbW8SSAoJdGFza19kYXRhGA4gAygLMisuYW50aW5vdGVfYXBwLk'
    'FudGlub3RlQWNjb3VudC5UYXNrRGF0YUVudHJ5Ugh0YXNrRGF0YRpTCg1UYXNrRGF0YUVudHJ5'
    'EhAKA2tleRgBIAEoDVIDa2V5EiwKBXZhbHVlGAIgASgLMhYuYW50aW5vdGVfYXBwLlRhc2tEYX'
    'RhUgV2YWx1ZToCOAFKBAgKEA0=');

@$core.Deprecated('Use serializedAccountRegistryDescriptor instead')
const SerializedAccountRegistry$json = {
  '1': 'SerializedAccountRegistry',
  '2': [
    {
      '1': 'accounts',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.antinote_app.AntinoteAccount',
      '10': 'accounts'
    },
    {
      '1': 'default_account_id',
      '3': 2,
      '4': 1,
      '5': 9,
      '10': 'defaultAccountId'
    },
  ],
};

/// Descriptor for `SerializedAccountRegistry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List serializedAccountRegistryDescriptor = $convert.base64Decode(
    'ChlTZXJpYWxpemVkQWNjb3VudFJlZ2lzdHJ5EjkKCGFjY291bnRzGAEgAygLMh0uYW50aW5vdG'
    'VfYXBwLkFudGlub3RlQWNjb3VudFIIYWNjb3VudHMSLAoSZGVmYXVsdF9hY2NvdW50X2lkGAIg'
    'ASgJUhBkZWZhdWx0QWNjb3VudElk');
