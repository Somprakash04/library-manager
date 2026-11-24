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
import '../entities/library.dart' as _i2;
import '../enums/fee_duration_unit.dart' as _i3;
import '../enums/shift_timing.dart' as _i4;
import 'package:library_manager_client/src/protocol/protocol.dart' as _i5;

abstract class FeePlan implements _i1.SerializableModel {
  FeePlan._({
    _i1.UuidValue? id,
    required this.libraryId,
    this.branch,
    required this.name,
    required this.durationUnit,
    required this.durationValue,
    required this.baseAmount,
    double? taxRatePercent,
    double? lateFeePerDay,
    int? gracePeriodDays,
    bool? includesLocker,
    required this.shiftTiming,
    bool? isActive,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       taxRatePercent = taxRatePercent ?? 0.0,
       lateFeePerDay = lateFeePerDay ?? 0.0,
       gracePeriodDays = gracePeriodDays ?? 3,
       includesLocker = includesLocker ?? false,
       isActive = isActive ?? true;

  factory FeePlan({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required String name,
    required _i3.FeeDurationUnit durationUnit,
    required int durationValue,
    required double baseAmount,
    double? taxRatePercent,
    double? lateFeePerDay,
    int? gracePeriodDays,
    bool? includesLocker,
    required _i4.ShiftTiming shiftTiming,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) = _FeePlanImpl;

  factory FeePlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return FeePlan(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      libraryId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['libraryId'],
      ),
      branch: jsonSerialization['branch'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.Library>(
              jsonSerialization['branch'],
            ),
      name: jsonSerialization['name'] as String,
      durationUnit: _i3.FeeDurationUnit.fromJson(
        (jsonSerialization['durationUnit'] as String),
      ),
      durationValue: jsonSerialization['durationValue'] as int,
      baseAmount: (jsonSerialization['baseAmount'] as num).toDouble(),
      taxRatePercent: (jsonSerialization['taxRatePercent'] as num?)?.toDouble(),
      lateFeePerDay: (jsonSerialization['lateFeePerDay'] as num?)?.toDouble(),
      gracePeriodDays: jsonSerialization['gracePeriodDays'] as int?,
      includesLocker: jsonSerialization['includesLocker'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['includesLocker']),
      shiftTiming: _i4.ShiftTiming.fromJson(
        (jsonSerialization['shiftTiming'] as String),
      ),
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

  _i1.UuidValue libraryId;

  _i2.Library? branch;

  String name;

  _i3.FeeDurationUnit durationUnit;

  int durationValue;

  double baseAmount;

  double taxRatePercent;

  double lateFeePerDay;

  int gracePeriodDays;

  bool includesLocker;

  _i4.ShiftTiming shiftTiming;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? deletedAt;

  /// Returns a shallow copy of this [FeePlan]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  FeePlan copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    _i2.Library? branch,
    String? name,
    _i3.FeeDurationUnit? durationUnit,
    int? durationValue,
    double? baseAmount,
    double? taxRatePercent,
    double? lateFeePerDay,
    int? gracePeriodDays,
    bool? includesLocker,
    _i4.ShiftTiming? shiftTiming,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeePlan',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJson(),
      'name': name,
      'durationUnit': durationUnit.toJson(),
      'durationValue': durationValue,
      'baseAmount': baseAmount,
      'taxRatePercent': taxRatePercent,
      'lateFeePerDay': lateFeePerDay,
      'gracePeriodDays': gracePeriodDays,
      'includesLocker': includesLocker,
      'shiftTiming': shiftTiming.toJson(),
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

class _FeePlanImpl extends FeePlan {
  _FeePlanImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required String name,
    required _i3.FeeDurationUnit durationUnit,
    required int durationValue,
    required double baseAmount,
    double? taxRatePercent,
    double? lateFeePerDay,
    int? gracePeriodDays,
    bool? includesLocker,
    required _i4.ShiftTiming shiftTiming,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) : super._(
         id: id,
         libraryId: libraryId,
         branch: branch,
         name: name,
         durationUnit: durationUnit,
         durationValue: durationValue,
         baseAmount: baseAmount,
         taxRatePercent: taxRatePercent,
         lateFeePerDay: lateFeePerDay,
         gracePeriodDays: gracePeriodDays,
         includesLocker: includesLocker,
         shiftTiming: shiftTiming,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
         deletedAt: deletedAt,
       );

  /// Returns a shallow copy of this [FeePlan]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  FeePlan copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    Object? branch = _Undefined,
    String? name,
    _i3.FeeDurationUnit? durationUnit,
    int? durationValue,
    double? baseAmount,
    double? taxRatePercent,
    double? lateFeePerDay,
    int? gracePeriodDays,
    bool? includesLocker,
    _i4.ShiftTiming? shiftTiming,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    Object? deletedAt = _Undefined,
  }) {
    return FeePlan(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      branch: branch is _i2.Library? ? branch : this.branch?.copyWith(),
      name: name ?? this.name,
      durationUnit: durationUnit ?? this.durationUnit,
      durationValue: durationValue ?? this.durationValue,
      baseAmount: baseAmount ?? this.baseAmount,
      taxRatePercent: taxRatePercent ?? this.taxRatePercent,
      lateFeePerDay: lateFeePerDay ?? this.lateFeePerDay,
      gracePeriodDays: gracePeriodDays ?? this.gracePeriodDays,
      includesLocker: includesLocker ?? this.includesLocker,
      shiftTiming: shiftTiming ?? this.shiftTiming,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt is DateTime? ? deletedAt : this.deletedAt,
    );
  }
}
