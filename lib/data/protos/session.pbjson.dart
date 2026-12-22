// This is a generated file - do not edit.
//
// Generated from session.proto.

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

@$core.Deprecated('Use sessionRegistryDescriptor instead')
const SessionRegistry$json = {
  '1': 'SessionRegistry',
  '2': [
    {
      '1': 'session',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.antinote_app.SessionRegistry.SessionEntry',
      '10': 'session'
    },
  ],
  '3': [SessionRegistry_SessionEntry$json],
};

@$core.Deprecated('Use sessionRegistryDescriptor instead')
const SessionRegistry_SessionEntry$json = {
  '1': 'SessionEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 12, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `SessionRegistry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRegistryDescriptor = $convert.base64Decode(
    'Cg9TZXNzaW9uUmVnaXN0cnkSRAoHc2Vzc2lvbhgBIAMoCzIqLmFudGlub3RlX2FwcC5TZXNzaW'
    '9uUmVnaXN0cnkuU2Vzc2lvbkVudHJ5UgdzZXNzaW9uGjoKDFNlc3Npb25FbnRyeRIQCgNrZXkY'
    'ASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoDFIFdmFsdWU6AjgB');
