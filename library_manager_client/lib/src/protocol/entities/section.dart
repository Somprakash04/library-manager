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

import 'package:serverpod_client/serverpod_client.dart' as _i1;
import '../entities/floor.dart' as _i2;
import 'package:library_manager_client/src/protocol/protocol.dart' as _i3;

abstract class Section implements _i1.SerializableModel {
  Section._({
    _i1.UuidValue? id,
    required this.floorId,
    this.floor,
    required this.name,
    required this.sectionType,
    required this.gridRows,
    required this.gridColumns,
    bool? isActive,
    required this.createdAt,
    required this.updatedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       isActive = isActive ?? true;

  factory Section({
    _i1.UuidValue? id,
    required _i1.UuidValue floorId,
    _i2.Floor? floor,
    required String name,
    required String sectionType,
    required int gridRows,
    required int gridColumns,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SectionImpl;

  factory Section.fromJson(Map<String, dynamic> jsonSerialization) {
    return Section(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      floorId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['floorId'],
      ),
      floor: jsonSerialization['floor'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.Floor>(jsonSerialization['floor']),
      name: jsonSerialization['name'] as String,
      sectionType: jsonSerialization['sectionType'] as String,
      gridRows: jsonSerialization['gridRows'] as int,
      gridColumns: jsonSerialization['gridColumns'] as int,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The id of the object.
  _i1.UuidValue id;

  _i1.UuidValue floorId;

  _i2.Floor? floor;

  String name;

  String sectionType;

  int gridRows;

  int gridColumns;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Section]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Section copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? floorId,
    _i2.Floor? floor,
    String? name,
    String? sectionType,
    int? gridRows,
    int? gridColumns,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Section',
      'id': id.toJson(),
      'floorId': floorId.toJson(),
      if (floor != null) 'floor': floor?.toJson(),
      'name': name,
      'sectionType': sectionType,
      'gridRows': gridRows,
      'gridColumns': gridColumns,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SectionImpl extends Section {
  _SectionImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue floorId,
    _i2.Floor? floor,
    required String name,
    required String sectionType,
    required int gridRows,
    required int gridColumns,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         floorId: floorId,
         floor: floor,
         name: name,
         sectionType: sectionType,
         gridRows: gridRows,
         gridColumns: gridColumns,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Section]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Section copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? floorId,
    Object? floor = _Undefined,
    String? name,
    String? sectionType,
    int? gridRows,
    int? gridColumns,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Section(
      id: id ?? this.id,
      floorId: floorId ?? this.floorId,
      floor: floor is _i2.Floor? ? floor : this.floor?.copyWith(),
      name: name ?? this.name,
      sectionType: sectionType ?? this.sectionType,
      gridRows: gridRows ?? this.gridRows,
      gridColumns: gridColumns ?? this.gridColumns,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
