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
import 'entities/audit_log.dart' as _i2;
import 'entities/fee_plan.dart' as _i3;
import 'entities/floor.dart' as _i4;
import 'entities/invoice.dart' as _i5;
import 'entities/library.dart' as _i6;
import 'entities/manager_profile.dart' as _i7;
import 'entities/notification.dart' as _i8;
import 'entities/payment.dart' as _i9;
import 'entities/seat.dart' as _i10;
import 'entities/seat_assignment.dart' as _i11;
import 'entities/seat_reservation.dart' as _i12;
import 'entities/section.dart' as _i13;
import 'entities/student.dart' as _i14;
import 'entities/student_membership.dart' as _i15;
import 'enums/fee_duration_unit.dart' as _i16;
import 'enums/id_proof_type.dart' as _i17;
import 'enums/invoice_status.dart' as _i18;
import 'enums/manager_role.dart' as _i19;
import 'enums/membership_status.dart' as _i20;
import 'enums/notification_channel.dart' as _i21;
import 'enums/notification_type.dart' as _i22;
import 'enums/payment_method.dart' as _i23;
import 'enums/payment_status.dart' as _i24;
import 'enums/reservation_status.dart' as _i25;
import 'enums/seat_assignment_status.dart' as _i26;
import 'enums/seat_status.dart' as _i27;
import 'enums/seat_type.dart' as _i28;
import 'enums/shift_timing.dart' as _i29;
import 'enums/student_status.dart' as _i30;
import 'greetings/greeting.dart' as _i31;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i32;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i33;
export 'entities/audit_log.dart';
export 'entities/fee_plan.dart';
export 'entities/floor.dart';
export 'entities/invoice.dart';
export 'entities/library.dart';
export 'entities/manager_profile.dart';
export 'entities/notification.dart';
export 'entities/payment.dart';
export 'entities/seat.dart';
export 'entities/seat_assignment.dart';
export 'entities/seat_reservation.dart';
export 'entities/section.dart';
export 'entities/student.dart';
export 'entities/student_membership.dart';
export 'enums/fee_duration_unit.dart';
export 'enums/id_proof_type.dart';
export 'enums/invoice_status.dart';
export 'enums/manager_role.dart';
export 'enums/membership_status.dart';
export 'enums/notification_channel.dart';
export 'enums/notification_type.dart';
export 'enums/payment_method.dart';
export 'enums/payment_status.dart';
export 'enums/reservation_status.dart';
export 'enums/seat_assignment_status.dart';
export 'enums/seat_status.dart';
export 'enums/seat_type.dart';
export 'enums/shift_timing.dart';
export 'enums/student_status.dart';
export 'greetings/greeting.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.AuditLog) {
      return _i2.AuditLog.fromJson(data) as T;
    }
    if (t == _i3.FeePlan) {
      return _i3.FeePlan.fromJson(data) as T;
    }
    if (t == _i4.Floor) {
      return _i4.Floor.fromJson(data) as T;
    }
    if (t == _i5.Invoice) {
      return _i5.Invoice.fromJson(data) as T;
    }
    if (t == _i6.Library) {
      return _i6.Library.fromJson(data) as T;
    }
    if (t == _i7.ManagerProfile) {
      return _i7.ManagerProfile.fromJson(data) as T;
    }
    if (t == _i8.Notification) {
      return _i8.Notification.fromJson(data) as T;
    }
    if (t == _i9.Payment) {
      return _i9.Payment.fromJson(data) as T;
    }
    if (t == _i10.Seat) {
      return _i10.Seat.fromJson(data) as T;
    }
    if (t == _i11.SeatAssignment) {
      return _i11.SeatAssignment.fromJson(data) as T;
    }
    if (t == _i12.SeatReservation) {
      return _i12.SeatReservation.fromJson(data) as T;
    }
    if (t == _i13.Section) {
      return _i13.Section.fromJson(data) as T;
    }
    if (t == _i14.Student) {
      return _i14.Student.fromJson(data) as T;
    }
    if (t == _i15.StudentMembership) {
      return _i15.StudentMembership.fromJson(data) as T;
    }
    if (t == _i16.FeeDurationUnit) {
      return _i16.FeeDurationUnit.fromJson(data) as T;
    }
    if (t == _i17.IdProofType) {
      return _i17.IdProofType.fromJson(data) as T;
    }
    if (t == _i18.InvoiceStatus) {
      return _i18.InvoiceStatus.fromJson(data) as T;
    }
    if (t == _i19.ManagerRole) {
      return _i19.ManagerRole.fromJson(data) as T;
    }
    if (t == _i20.MembershipStatus) {
      return _i20.MembershipStatus.fromJson(data) as T;
    }
    if (t == _i21.NotificationChannel) {
      return _i21.NotificationChannel.fromJson(data) as T;
    }
    if (t == _i22.NotificationType) {
      return _i22.NotificationType.fromJson(data) as T;
    }
    if (t == _i23.PaymentMethod) {
      return _i23.PaymentMethod.fromJson(data) as T;
    }
    if (t == _i24.PaymentStatus) {
      return _i24.PaymentStatus.fromJson(data) as T;
    }
    if (t == _i25.ReservationStatus) {
      return _i25.ReservationStatus.fromJson(data) as T;
    }
    if (t == _i26.SeatAssignmentStatus) {
      return _i26.SeatAssignmentStatus.fromJson(data) as T;
    }
    if (t == _i27.SeatStatus) {
      return _i27.SeatStatus.fromJson(data) as T;
    }
    if (t == _i28.SeatType) {
      return _i28.SeatType.fromJson(data) as T;
    }
    if (t == _i29.ShiftTiming) {
      return _i29.ShiftTiming.fromJson(data) as T;
    }
    if (t == _i30.StudentStatus) {
      return _i30.StudentStatus.fromJson(data) as T;
    }
    if (t == _i31.Greeting) {
      return _i31.Greeting.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.AuditLog?>()) {
      return (data != null ? _i2.AuditLog.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.FeePlan?>()) {
      return (data != null ? _i3.FeePlan.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Floor?>()) {
      return (data != null ? _i4.Floor.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.Invoice?>()) {
      return (data != null ? _i5.Invoice.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Library?>()) {
      return (data != null ? _i6.Library.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.ManagerProfile?>()) {
      return (data != null ? _i7.ManagerProfile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Notification?>()) {
      return (data != null ? _i8.Notification.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Payment?>()) {
      return (data != null ? _i9.Payment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.Seat?>()) {
      return (data != null ? _i10.Seat.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.SeatAssignment?>()) {
      return (data != null ? _i11.SeatAssignment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.SeatReservation?>()) {
      return (data != null ? _i12.SeatReservation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.Section?>()) {
      return (data != null ? _i13.Section.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.Student?>()) {
      return (data != null ? _i14.Student.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.StudentMembership?>()) {
      return (data != null ? _i15.StudentMembership.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.FeeDurationUnit?>()) {
      return (data != null ? _i16.FeeDurationUnit.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.IdProofType?>()) {
      return (data != null ? _i17.IdProofType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.InvoiceStatus?>()) {
      return (data != null ? _i18.InvoiceStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.ManagerRole?>()) {
      return (data != null ? _i19.ManagerRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.MembershipStatus?>()) {
      return (data != null ? _i20.MembershipStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.NotificationChannel?>()) {
      return (data != null ? _i21.NotificationChannel.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.NotificationType?>()) {
      return (data != null ? _i22.NotificationType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.PaymentMethod?>()) {
      return (data != null ? _i23.PaymentMethod.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.PaymentStatus?>()) {
      return (data != null ? _i24.PaymentStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.ReservationStatus?>()) {
      return (data != null ? _i25.ReservationStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i26.SeatAssignmentStatus?>()) {
      return (data != null ? _i26.SeatAssignmentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i27.SeatStatus?>()) {
      return (data != null ? _i27.SeatStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i28.SeatType?>()) {
      return (data != null ? _i28.SeatType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i29.ShiftTiming?>()) {
      return (data != null ? _i29.ShiftTiming.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i30.StudentStatus?>()) {
      return (data != null ? _i30.StudentStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i31.Greeting?>()) {
      return (data != null ? _i31.Greeting.fromJson(data) : null) as T;
    }
    try {
      return _i32.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i33.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.AuditLog => 'AuditLog',
      _i3.FeePlan => 'FeePlan',
      _i4.Floor => 'Floor',
      _i5.Invoice => 'Invoice',
      _i6.Library => 'Library',
      _i7.ManagerProfile => 'ManagerProfile',
      _i8.Notification => 'Notification',
      _i9.Payment => 'Payment',
      _i10.Seat => 'Seat',
      _i11.SeatAssignment => 'SeatAssignment',
      _i12.SeatReservation => 'SeatReservation',
      _i13.Section => 'Section',
      _i14.Student => 'Student',
      _i15.StudentMembership => 'StudentMembership',
      _i16.FeeDurationUnit => 'FeeDurationUnit',
      _i17.IdProofType => 'IdProofType',
      _i18.InvoiceStatus => 'InvoiceStatus',
      _i19.ManagerRole => 'ManagerRole',
      _i20.MembershipStatus => 'MembershipStatus',
      _i21.NotificationChannel => 'NotificationChannel',
      _i22.NotificationType => 'NotificationType',
      _i23.PaymentMethod => 'PaymentMethod',
      _i24.PaymentStatus => 'PaymentStatus',
      _i25.ReservationStatus => 'ReservationStatus',
      _i26.SeatAssignmentStatus => 'SeatAssignmentStatus',
      _i27.SeatStatus => 'SeatStatus',
      _i28.SeatType => 'SeatType',
      _i29.ShiftTiming => 'ShiftTiming',
      _i30.StudentStatus => 'StudentStatus',
      _i31.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'library_manager.',
        '',
      );
    }

    switch (data) {
      case _i2.AuditLog():
        return 'AuditLog';
      case _i3.FeePlan():
        return 'FeePlan';
      case _i4.Floor():
        return 'Floor';
      case _i5.Invoice():
        return 'Invoice';
      case _i6.Library():
        return 'Library';
      case _i7.ManagerProfile():
        return 'ManagerProfile';
      case _i8.Notification():
        return 'Notification';
      case _i9.Payment():
        return 'Payment';
      case _i10.Seat():
        return 'Seat';
      case _i11.SeatAssignment():
        return 'SeatAssignment';
      case _i12.SeatReservation():
        return 'SeatReservation';
      case _i13.Section():
        return 'Section';
      case _i14.Student():
        return 'Student';
      case _i15.StudentMembership():
        return 'StudentMembership';
      case _i16.FeeDurationUnit():
        return 'FeeDurationUnit';
      case _i17.IdProofType():
        return 'IdProofType';
      case _i18.InvoiceStatus():
        return 'InvoiceStatus';
      case _i19.ManagerRole():
        return 'ManagerRole';
      case _i20.MembershipStatus():
        return 'MembershipStatus';
      case _i21.NotificationChannel():
        return 'NotificationChannel';
      case _i22.NotificationType():
        return 'NotificationType';
      case _i23.PaymentMethod():
        return 'PaymentMethod';
      case _i24.PaymentStatus():
        return 'PaymentStatus';
      case _i25.ReservationStatus():
        return 'ReservationStatus';
      case _i26.SeatAssignmentStatus():
        return 'SeatAssignmentStatus';
      case _i27.SeatStatus():
        return 'SeatStatus';
      case _i28.SeatType():
        return 'SeatType';
      case _i29.ShiftTiming():
        return 'ShiftTiming';
      case _i30.StudentStatus():
        return 'StudentStatus';
      case _i31.Greeting():
        return 'Greeting';
    }
    className = _i32.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i33.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AuditLog') {
      return deserialize<_i2.AuditLog>(data['data']);
    }
    if (dataClassName == 'FeePlan') {
      return deserialize<_i3.FeePlan>(data['data']);
    }
    if (dataClassName == 'Floor') {
      return deserialize<_i4.Floor>(data['data']);
    }
    if (dataClassName == 'Invoice') {
      return deserialize<_i5.Invoice>(data['data']);
    }
    if (dataClassName == 'Library') {
      return deserialize<_i6.Library>(data['data']);
    }
    if (dataClassName == 'ManagerProfile') {
      return deserialize<_i7.ManagerProfile>(data['data']);
    }
    if (dataClassName == 'Notification') {
      return deserialize<_i8.Notification>(data['data']);
    }
    if (dataClassName == 'Payment') {
      return deserialize<_i9.Payment>(data['data']);
    }
    if (dataClassName == 'Seat') {
      return deserialize<_i10.Seat>(data['data']);
    }
    if (dataClassName == 'SeatAssignment') {
      return deserialize<_i11.SeatAssignment>(data['data']);
    }
    if (dataClassName == 'SeatReservation') {
      return deserialize<_i12.SeatReservation>(data['data']);
    }
    if (dataClassName == 'Section') {
      return deserialize<_i13.Section>(data['data']);
    }
    if (dataClassName == 'Student') {
      return deserialize<_i14.Student>(data['data']);
    }
    if (dataClassName == 'StudentMembership') {
      return deserialize<_i15.StudentMembership>(data['data']);
    }
    if (dataClassName == 'FeeDurationUnit') {
      return deserialize<_i16.FeeDurationUnit>(data['data']);
    }
    if (dataClassName == 'IdProofType') {
      return deserialize<_i17.IdProofType>(data['data']);
    }
    if (dataClassName == 'InvoiceStatus') {
      return deserialize<_i18.InvoiceStatus>(data['data']);
    }
    if (dataClassName == 'ManagerRole') {
      return deserialize<_i19.ManagerRole>(data['data']);
    }
    if (dataClassName == 'MembershipStatus') {
      return deserialize<_i20.MembershipStatus>(data['data']);
    }
    if (dataClassName == 'NotificationChannel') {
      return deserialize<_i21.NotificationChannel>(data['data']);
    }
    if (dataClassName == 'NotificationType') {
      return deserialize<_i22.NotificationType>(data['data']);
    }
    if (dataClassName == 'PaymentMethod') {
      return deserialize<_i23.PaymentMethod>(data['data']);
    }
    if (dataClassName == 'PaymentStatus') {
      return deserialize<_i24.PaymentStatus>(data['data']);
    }
    if (dataClassName == 'ReservationStatus') {
      return deserialize<_i25.ReservationStatus>(data['data']);
    }
    if (dataClassName == 'SeatAssignmentStatus') {
      return deserialize<_i26.SeatAssignmentStatus>(data['data']);
    }
    if (dataClassName == 'SeatStatus') {
      return deserialize<_i27.SeatStatus>(data['data']);
    }
    if (dataClassName == 'SeatType') {
      return deserialize<_i28.SeatType>(data['data']);
    }
    if (dataClassName == 'ShiftTiming') {
      return deserialize<_i29.ShiftTiming>(data['data']);
    }
    if (dataClassName == 'StudentStatus') {
      return deserialize<_i30.StudentStatus>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i31.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i32.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i33.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i32.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i33.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
