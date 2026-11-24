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

abstract class Library implements _i1.SerializableModel {
  Library._({
    _i1.UuidValue? id,
    required this.name,
    required this.slug,
    required this.email,
    required this.phone,
    required this.address,
    required this.city,
    required this.state,
    required this.pincode,
    this.operatingHours,
    this.settingsJson,
    bool? isActive,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       isActive = isActive ?? true;

  factory Library({
    _i1.UuidValue? id,
    required String name,
    required String slug,
    required String email,
    required String phone,
    required String address,
    required String city,
    required String state,
    required String pincode,
    String? operatingHours,
    String? settingsJson,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) = _LibraryImpl;

  factory Library.fromJson(Map<String, dynamic> jsonSerialization) {
    return Library(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      slug: jsonSerialization['slug'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      address: jsonSerialization['address'] as String,
      city: jsonSerialization['city'] as String,
      state: jsonSerialization['state'] as String,
      pincode: jsonSerialization['pincode'] as String,
      operatingHours: jsonSerialization['operatingHours'] as String?,
      settingsJson: jsonSerialization['settingsJson'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      deletedAt: jsonSerialization['deletedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['deletedAt']),
    );
  }

  /// The id of the object.
  _i1.UuidValue id;

  String name;

  String slug;

  String email;

  String phone;

  String address;

  String city;

  String state;

  String pincode;

  String? operatingHours;

  String? settingsJson;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? deletedAt;

  /// Returns a shallow copy of this [Library]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Library copyWith({
    _i1.UuidValue? id,
    String? name,
    String? slug,
    String? email,
    String? phone,
    String? address,
    String? city,
    String? state,
    String? pincode,
    String? operatingHours,
    String? settingsJson,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Library',
      'id': id.toJson(),
      'name': name,
      'slug': slug,
      'email': email,
      'phone': phone,
      'address': address,
      'city': city,
      'state': state,
      'pincode': pincode,
      if (operatingHours != null) 'operatingHours': operatingHours,
      if (settingsJson != null) 'settingsJson': settingsJson,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LibraryImpl extends Library {
  _LibraryImpl({
    _i1.UuidValue? id,
    required String name,
    required String slug,
    required String email,
    required String phone,
    required String address,
    required String city,
    required String state,
    required String pincode,
    String? operatingHours,
    String? settingsJson,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) : super._(
         id: id,
         name: name,
         slug: slug,
         email: email,
         phone: phone,
         address: address,
         city: city,
         state: state,
         pincode: pincode,
         operatingHours: operatingHours,
         settingsJson: settingsJson,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
         deletedAt: deletedAt,
       );

  /// Returns a shallow copy of this [Library]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Library copyWith({
    _i1.UuidValue? id,
    String? name,
    String? slug,
    String? email,
    String? phone,
    String? address,
    String? city,
    String? state,
    String? pincode,
    Object? operatingHours = _Undefined,
    Object? settingsJson = _Undefined,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    Object? deletedAt = _Undefined,
  }) {
    return Library(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      pincode: pincode ?? this.pincode,
      operatingHours: operatingHours is String?
          ? operatingHours
          : this.operatingHours,
      settingsJson: settingsJson is String? ? settingsJson : this.settingsJson,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt is DateTime? ? deletedAt : this.deletedAt,
    );
  }
}
