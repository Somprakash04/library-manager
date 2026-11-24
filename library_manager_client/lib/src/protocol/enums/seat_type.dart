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

enum SeatType implements _i1.SerializableModel {
  standard,
  premiumErgonomic,
  recliner,
  privateCubicle;

  static SeatType fromJson(String name) {
    switch (name) {
      case 'standard':
        return SeatType.standard;
      case 'premiumErgonomic':
        return SeatType.premiumErgonomic;
      case 'recliner':
        return SeatType.recliner;
      case 'privateCubicle':
        return SeatType.privateCubicle;
      default:
        throw ArgumentError('Value "$name" cannot be converted to "SeatType"');
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
