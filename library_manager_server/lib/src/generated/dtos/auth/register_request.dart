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

abstract class RegisterRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  RegisterRequest._({
    required this.fullName,
    required this.email,
    required this.password,
    required this.phone,
    required this.libraryName,
    required this.librarySlug,
    required this.address,
    required this.city,
    required this.state,
    required this.pincode,
  });

  factory RegisterRequest({
    required String fullName,
    required String email,
    required String password,
    required String phone,
    required String libraryName,
    required String librarySlug,
    required String address,
    required String city,
    required String state,
    required String pincode,
  }) = _RegisterRequestImpl;

  factory RegisterRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RegisterRequest(
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      password: jsonSerialization['password'] as String,
      phone: jsonSerialization['phone'] as String,
      libraryName: jsonSerialization['libraryName'] as String,
      librarySlug: jsonSerialization['librarySlug'] as String,
      address: jsonSerialization['address'] as String,
      city: jsonSerialization['city'] as String,
      state: jsonSerialization['state'] as String,
      pincode: jsonSerialization['pincode'] as String,
    );
  }

  String fullName;

  String email;

  String password;

  String phone;

  String libraryName;

  String librarySlug;

  String address;

  String city;

  String state;

  String pincode;

  /// Returns a shallow copy of this [RegisterRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RegisterRequest copyWith({
    String? fullName,
    String? email,
    String? password,
    String? phone,
    String? libraryName,
    String? librarySlug,
    String? address,
    String? city,
    String? state,
    String? pincode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RegisterRequest',
      'fullName': fullName,
      'email': email,
      'password': password,
      'phone': phone,
      'libraryName': libraryName,
      'librarySlug': librarySlug,
      'address': address,
      'city': city,
      'state': state,
      'pincode': pincode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RegisterRequest',
      'fullName': fullName,
      'email': email,
      'password': password,
      'phone': phone,
      'libraryName': libraryName,
      'librarySlug': librarySlug,
      'address': address,
      'city': city,
      'state': state,
      'pincode': pincode,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _RegisterRequestImpl extends RegisterRequest {
  _RegisterRequestImpl({
    required String fullName,
    required String email,
    required String password,
    required String phone,
    required String libraryName,
    required String librarySlug,
    required String address,
    required String city,
    required String state,
    required String pincode,
  }) : super._(
         fullName: fullName,
         email: email,
         password: password,
         phone: phone,
         libraryName: libraryName,
         librarySlug: librarySlug,
         address: address,
         city: city,
         state: state,
         pincode: pincode,
       );

  /// Returns a shallow copy of this [RegisterRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RegisterRequest copyWith({
    String? fullName,
    String? email,
    String? password,
    String? phone,
    String? libraryName,
    String? librarySlug,
    String? address,
    String? city,
    String? state,
    String? pincode,
  }) {
    return RegisterRequest(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      password: password ?? this.password,
      phone: phone ?? this.phone,
      libraryName: libraryName ?? this.libraryName,
      librarySlug: librarySlug ?? this.librarySlug,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      pincode: pincode ?? this.pincode,
    );
  }
}
