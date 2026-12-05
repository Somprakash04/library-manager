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

abstract class ResetPasswordRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ResetPasswordRequest._({
    required this.passwordResetRequestId,
    required this.verificationCode,
    required this.newPassword,
  });

  factory ResetPasswordRequest({
    required String passwordResetRequestId,
    required String verificationCode,
    required String newPassword,
  }) = _ResetPasswordRequestImpl;

  factory ResetPasswordRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ResetPasswordRequest(
      passwordResetRequestId:
          jsonSerialization['passwordResetRequestId'] as String,
      verificationCode: jsonSerialization['verificationCode'] as String,
      newPassword: jsonSerialization['newPassword'] as String,
    );
  }

  String passwordResetRequestId;

  String verificationCode;

  String newPassword;

  /// Returns a shallow copy of this [ResetPasswordRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ResetPasswordRequest copyWith({
    String? passwordResetRequestId,
    String? verificationCode,
    String? newPassword,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResetPasswordRequest',
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
      'newPassword': newPassword,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResetPasswordRequest',
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
      'newPassword': newPassword,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _ResetPasswordRequestImpl extends ResetPasswordRequest {
  _ResetPasswordRequestImpl({
    required String passwordResetRequestId,
    required String verificationCode,
    required String newPassword,
  }) : super._(
         passwordResetRequestId: passwordResetRequestId,
         verificationCode: verificationCode,
         newPassword: newPassword,
       );

  /// Returns a shallow copy of this [ResetPasswordRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ResetPasswordRequest copyWith({
    String? passwordResetRequestId,
    String? verificationCode,
    String? newPassword,
  }) {
    return ResetPasswordRequest(
      passwordResetRequestId:
          passwordResetRequestId ?? this.passwordResetRequestId,
      verificationCode: verificationCode ?? this.verificationCode,
      newPassword: newPassword ?? this.newPassword,
    );
  }
}
