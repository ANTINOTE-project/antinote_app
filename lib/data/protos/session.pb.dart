// This is a generated file - do not edit.
//
// Generated from session.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class SessionRegistry extends $pb.GeneratedMessage {
  factory SessionRegistry({
    $core.Iterable<$core.MapEntry<$core.String, $core.List<$core.int>>>?
        session,
  }) {
    final result = create();
    if (session != null) result.session.addEntries(session);
    return result;
  }

  SessionRegistry._();

  factory SessionRegistry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SessionRegistry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRegistry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'antinote_app'),
      createEmptyInstance: create)
    ..m<$core.String, $core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'session',
        entryClassName: 'SessionRegistry.SessionEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OY,
        packageName: const $pb.PackageName('antinote_app'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRegistry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRegistry copyWith(void Function(SessionRegistry) updates) =>
      super.copyWith((message) => updates(message as SessionRegistry))
          as SessionRegistry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SessionRegistry create() => SessionRegistry._();
  @$core.override
  SessionRegistry createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SessionRegistry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionRegistry>(create);
  static SessionRegistry? _defaultInstance;

  /// Maps account UIDs to raw sessions. This map does not automatically update when accounts in the
  /// [AccountRegistry] change. Manual updates need to be sent to delete obsolete sessions.
  @$pb.TagNumber(1)
  $pb.PbMap<$core.String, $core.List<$core.int>> get session => $_getMap(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
