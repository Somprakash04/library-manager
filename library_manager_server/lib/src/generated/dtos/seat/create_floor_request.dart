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

abstract class CreateFloorRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  CreateFloorRequest._({
    required this.name,
    required this.floorNumber,
    this.description,
  });

  factory CreateFloorRequest({
    required String name,
    required int floorNumber,
    String? description,
  }) = _CreateFloorRequestImpl;

  factory CreateFloorRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return CreateFloorRequest(
      name: jsonSerialization['name'] as String,
      floorNumber: jsonSerialization['floorNumber'] as int,
      description: jsonSerialization['description'] as String?,
    );
  }

  String name;

  int floorNumber;

  String? description;

  /// Returns a shallow copy of this [CreateFloorRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CreateFloorRequest copyWith({
    String? name,
    int? floorNumber,
    String? description,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CreateFloorRequest',
      'name': name,
      'floorNumber': floorNumber,
      if (description != null) 'description': description,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CreateFloorRequest',
      'name': name,
      'floorNumber': floorNumber,
      if (description != null) 'description': description,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CreateFloorRequestImpl extends CreateFloorRequest {
  _CreateFloorRequestImpl({
    required String name,
    required int floorNumber,
    String? description,
  }) : super._(
         name: name,
         floorNumber: floorNumber,
         description: description,
       );

  /// Returns a shallow copy of this [CreateFloorRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CreateFloorRequest copyWith({
    String? name,
    int? floorNumber,
    Object? description = _Undefined,
  }) {
    return CreateFloorRequest(
      name: name ?? this.name,
      floorNumber: floorNumber ?? this.floorNumber,
      description: description is String? ? description : this.description,
    );
  }
}
