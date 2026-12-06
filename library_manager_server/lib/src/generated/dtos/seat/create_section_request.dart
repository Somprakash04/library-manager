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

abstract class CreateSectionRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  CreateSectionRequest._({
    required this.floorId,
    required this.name,
    required this.sectionType,
    required this.gridRows,
    required this.gridColumns,
  });

  factory CreateSectionRequest({
    required _i1.UuidValue floorId,
    required String name,
    required String sectionType,
    required int gridRows,
    required int gridColumns,
  }) = _CreateSectionRequestImpl;

  factory CreateSectionRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CreateSectionRequest(
      floorId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['floorId'],
      ),
      name: jsonSerialization['name'] as String,
      sectionType: jsonSerialization['sectionType'] as String,
      gridRows: jsonSerialization['gridRows'] as int,
      gridColumns: jsonSerialization['gridColumns'] as int,
    );
  }

  _i1.UuidValue floorId;

  String name;

  String sectionType;

  int gridRows;

  int gridColumns;

  /// Returns a shallow copy of this [CreateSectionRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CreateSectionRequest copyWith({
    _i1.UuidValue? floorId,
    String? name,
    String? sectionType,
    int? gridRows,
    int? gridColumns,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CreateSectionRequest',
      'floorId': floorId.toJson(),
      'name': name,
      'sectionType': sectionType,
      'gridRows': gridRows,
      'gridColumns': gridColumns,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CreateSectionRequest',
      'floorId': floorId.toJson(),
      'name': name,
      'sectionType': sectionType,
      'gridRows': gridRows,
      'gridColumns': gridColumns,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _CreateSectionRequestImpl extends CreateSectionRequest {
  _CreateSectionRequestImpl({
    required _i1.UuidValue floorId,
    required String name,
    required String sectionType,
    required int gridRows,
    required int gridColumns,
  }) : super._(
         floorId: floorId,
         name: name,
         sectionType: sectionType,
         gridRows: gridRows,
         gridColumns: gridColumns,
       );

  /// Returns a shallow copy of this [CreateSectionRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CreateSectionRequest copyWith({
    _i1.UuidValue? floorId,
    String? name,
    String? sectionType,
    int? gridRows,
    int? gridColumns,
  }) {
    return CreateSectionRequest(
      floorId: floorId ?? this.floorId,
      name: name ?? this.name,
      sectionType: sectionType ?? this.sectionType,
      gridRows: gridRows ?? this.gridRows,
      gridColumns: gridColumns ?? this.gridColumns,
    );
  }
}
