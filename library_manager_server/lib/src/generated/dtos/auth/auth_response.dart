/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod/serverpod.dart' as _i1;
import '../../entities/manager_profile.dart' as _i2;
import '../../entities/library.dart' as _i3;
import 'package:library_manager_server/src/generated/protocol.dart' as _i4;

abstract class AuthResponse
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AuthResponse._({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresInSeconds,
    required this.manager,
    required this.branch,
  });

  factory AuthResponse({
    required String accessToken,
    required String refreshToken,
    required String tokenType,
    required int expiresInSeconds,
    required _i2.ManagerProfile manager,
    required _i3.Library branch,
  }) = _AuthResponseImpl;

  factory AuthResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthResponse(
      accessToken: jsonSerialization['accessToken'] as String,
      refreshToken: jsonSerialization['refreshToken'] as String,
      tokenType: jsonSerialization['tokenType'] as String,
      expiresInSeconds: jsonSerialization['expiresInSeconds'] as int,
      manager: _i4.Protocol().deserialize<_i2.ManagerProfile>(
        jsonSerialization['manager'],
      ),
      branch: _i4.Protocol().deserialize<_i3.Library>(
        jsonSerialization['branch'],
      ),
    );
  }

  String accessToken;

  String refreshToken;

  String tokenType;

  int expiresInSeconds;

  _i2.ManagerProfile manager;

  _i3.Library branch;

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AuthResponse copyWith({
    String? accessToken,
    String? refreshToken,
    String? tokenType,
    int? expiresInSeconds,
    _i2.ManagerProfile? manager,
    _i3.Library? branch,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuthResponse',
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'tokenType': tokenType,
      'expiresInSeconds': expiresInSeconds,
      'manager': manager.toJson(),
      'branch': branch.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuthResponse',
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'tokenType': tokenType,
      'expiresInSeconds': expiresInSeconds,
      'manager': manager.toJsonForProtocol(),
      'branch': branch.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _AuthResponseImpl extends AuthResponse {
  _AuthResponseImpl({
    required String accessToken,
    required String refreshToken,
    required String tokenType,
    required int expiresInSeconds,
    required _i2.ManagerProfile manager,
    required _i3.Library branch,
  }) : super._(
         accessToken: accessToken,
         refreshToken: refreshToken,
         tokenType: tokenType,
         expiresInSeconds: expiresInSeconds,
         manager: manager,
         branch: branch,
       );

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AuthResponse copyWith({
    String? accessToken,
    String? refreshToken,
    String? tokenType,
    int? expiresInSeconds,
    _i2.ManagerProfile? manager,
    _i3.Library? branch,
  }) {
    return AuthResponse(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      tokenType: tokenType ?? this.tokenType,
      expiresInSeconds: expiresInSeconds ?? this.expiresInSeconds,
      manager: manager ?? this.manager.copyWith(),
      branch: branch ?? this.branch.copyWith(),
    );
  }
}
