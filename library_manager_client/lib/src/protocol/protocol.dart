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
import 'dtos/auth/api_response.dart' as _i2;
import 'dtos/auth/auth_response.dart' as _i3;
import 'dtos/auth/forgot_password_request.dart' as _i4;
import 'dtos/auth/login_request.dart' as _i5;
import 'dtos/auth/refresh_token_request.dart' as _i6;
import 'dtos/auth/register_request.dart' as _i7;
import 'dtos/auth/reset_password_request.dart' as _i8;
import 'entities/audit_log.dart' as _i9;
import 'entities/fee_plan.dart' as _i10;
import 'entities/floor.dart' as _i11;
import 'entities/invoice.dart' as _i12;
import 'entities/library.dart' as _i13;
import 'entities/manager_profile.dart' as _i14;
import 'entities/notification.dart' as _i15;
import 'entities/payment.dart' as _i16;
import 'entities/seat.dart' as _i17;
import 'entities/seat_assignment.dart' as _i18;
import 'entities/seat_reservation.dart' as _i19;
import 'entities/section.dart' as _i20;
import 'entities/student.dart' as _i21;
import 'entities/student_membership.dart' as _i22;
import 'enums/fee_duration_unit.dart' as _i23;
import 'enums/id_proof_type.dart' as _i24;
import 'enums/invoice_status.dart' as _i25;
import 'enums/manager_role.dart' as _i26;
import 'enums/membership_status.dart' as _i27;
import 'enums/notification_channel.dart' as _i28;
import 'enums/notification_type.dart' as _i29;
import 'enums/payment_method.dart' as _i30;
import 'enums/payment_status.dart' as _i31;
import 'enums/reservation_status.dart' as _i32;
import 'enums/seat_assignment_status.dart' as _i33;
import 'enums/seat_status.dart' as _i34;
import 'enums/seat_type.dart' as _i35;
import 'enums/shift_timing.dart' as _i36;
import 'enums/student_status.dart' as _i37;
import 'greetings/greeting.dart' as _i38;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i39;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i40;
export 'dtos/auth/api_response.dart';
export 'dtos/auth/auth_response.dart';
export 'dtos/auth/forgot_password_request.dart';
export 'dtos/auth/login_request.dart';
export 'dtos/auth/refresh_token_request.dart';
export 'dtos/auth/register_request.dart';
export 'dtos/auth/reset_password_request.dart';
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

    if (t == _i2.ApiResponse) {
      return _i2.ApiResponse.fromJson(data) as T;
    }
    if (t == _i3.AuthResponse) {
      return _i3.AuthResponse.fromJson(data) as T;
    }
    if (t == _i4.ForgotPasswordRequest) {
      return _i4.ForgotPasswordRequest.fromJson(data) as T;
    }
    if (t == _i5.LoginRequest) {
      return _i5.LoginRequest.fromJson(data) as T;
    }
    if (t == _i6.RefreshTokenRequest) {
      return _i6.RefreshTokenRequest.fromJson(data) as T;
    }
    if (t == _i7.RegisterRequest) {
      return _i7.RegisterRequest.fromJson(data) as T;
    }
    if (t == _i8.ResetPasswordRequest) {
      return _i8.ResetPasswordRequest.fromJson(data) as T;
    }
    if (t == _i9.AuditLog) {
      return _i9.AuditLog.fromJson(data) as T;
    }
    if (t == _i10.FeePlan) {
      return _i10.FeePlan.fromJson(data) as T;
    }
    if (t == _i11.Floor) {
      return _i11.Floor.fromJson(data) as T;
    }
    if (t == _i12.Invoice) {
      return _i12.Invoice.fromJson(data) as T;
    }
    if (t == _i13.Library) {
      return _i13.Library.fromJson(data) as T;
    }
    if (t == _i14.ManagerProfile) {
      return _i14.ManagerProfile.fromJson(data) as T;
    }
    if (t == _i15.Notification) {
      return _i15.Notification.fromJson(data) as T;
    }
    if (t == _i16.Payment) {
      return _i16.Payment.fromJson(data) as T;
    }
    if (t == _i17.Seat) {
      return _i17.Seat.fromJson(data) as T;
    }
    if (t == _i18.SeatAssignment) {
      return _i18.SeatAssignment.fromJson(data) as T;
    }
    if (t == _i19.SeatReservation) {
      return _i19.SeatReservation.fromJson(data) as T;
    }
    if (t == _i20.Section) {
      return _i20.Section.fromJson(data) as T;
    }
    if (t == _i21.Student) {
      return _i21.Student.fromJson(data) as T;
    }
    if (t == _i22.StudentMembership) {
      return _i22.StudentMembership.fromJson(data) as T;
    }
    if (t == _i23.FeeDurationUnit) {
      return _i23.FeeDurationUnit.fromJson(data) as T;
    }
    if (t == _i24.IdProofType) {
      return _i24.IdProofType.fromJson(data) as T;
    }
    if (t == _i25.InvoiceStatus) {
      return _i25.InvoiceStatus.fromJson(data) as T;
    }
    if (t == _i26.ManagerRole) {
      return _i26.ManagerRole.fromJson(data) as T;
    }
    if (t == _i27.MembershipStatus) {
      return _i27.MembershipStatus.fromJson(data) as T;
    }
    if (t == _i28.NotificationChannel) {
      return _i28.NotificationChannel.fromJson(data) as T;
    }
    if (t == _i29.NotificationType) {
      return _i29.NotificationType.fromJson(data) as T;
    }
    if (t == _i30.PaymentMethod) {
      return _i30.PaymentMethod.fromJson(data) as T;
    }
    if (t == _i31.PaymentStatus) {
      return _i31.PaymentStatus.fromJson(data) as T;
    }
    if (t == _i32.ReservationStatus) {
      return _i32.ReservationStatus.fromJson(data) as T;
    }
    if (t == _i33.SeatAssignmentStatus) {
      return _i33.SeatAssignmentStatus.fromJson(data) as T;
    }
    if (t == _i34.SeatStatus) {
      return _i34.SeatStatus.fromJson(data) as T;
    }
    if (t == _i35.SeatType) {
      return _i35.SeatType.fromJson(data) as T;
    }
    if (t == _i36.ShiftTiming) {
      return _i36.ShiftTiming.fromJson(data) as T;
    }
    if (t == _i37.StudentStatus) {
      return _i37.StudentStatus.fromJson(data) as T;
    }
    if (t == _i38.Greeting) {
      return _i38.Greeting.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.ApiResponse?>()) {
      return (data != null ? _i2.ApiResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.AuthResponse?>()) {
      return (data != null ? _i3.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.ForgotPasswordRequest?>()) {
      return (data != null ? _i4.ForgotPasswordRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i5.LoginRequest?>()) {
      return (data != null ? _i5.LoginRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.RefreshTokenRequest?>()) {
      return (data != null ? _i6.RefreshTokenRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i7.RegisterRequest?>()) {
      return (data != null ? _i7.RegisterRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.ResetPasswordRequest?>()) {
      return (data != null ? _i8.ResetPasswordRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i9.AuditLog?>()) {
      return (data != null ? _i9.AuditLog.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.FeePlan?>()) {
      return (data != null ? _i10.FeePlan.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.Floor?>()) {
      return (data != null ? _i11.Floor.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.Invoice?>()) {
      return (data != null ? _i12.Invoice.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.Library?>()) {
      return (data != null ? _i13.Library.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.ManagerProfile?>()) {
      return (data != null ? _i14.ManagerProfile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.Notification?>()) {
      return (data != null ? _i15.Notification.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.Payment?>()) {
      return (data != null ? _i16.Payment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.Seat?>()) {
      return (data != null ? _i17.Seat.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.SeatAssignment?>()) {
      return (data != null ? _i18.SeatAssignment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.SeatReservation?>()) {
      return (data != null ? _i19.SeatReservation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.Section?>()) {
      return (data != null ? _i20.Section.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.Student?>()) {
      return (data != null ? _i21.Student.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.StudentMembership?>()) {
      return (data != null ? _i22.StudentMembership.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.FeeDurationUnit?>()) {
      return (data != null ? _i23.FeeDurationUnit.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.IdProofType?>()) {
      return (data != null ? _i24.IdProofType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.InvoiceStatus?>()) {
      return (data != null ? _i25.InvoiceStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i26.ManagerRole?>()) {
      return (data != null ? _i26.ManagerRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.MembershipStatus?>()) {
      return (data != null ? _i27.MembershipStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i28.NotificationChannel?>()) {
      return (data != null ? _i28.NotificationChannel.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i29.NotificationType?>()) {
      return (data != null ? _i29.NotificationType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i30.PaymentMethod?>()) {
      return (data != null ? _i30.PaymentMethod.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i31.PaymentStatus?>()) {
      return (data != null ? _i31.PaymentStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.ReservationStatus?>()) {
      return (data != null ? _i32.ReservationStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i33.SeatAssignmentStatus?>()) {
      return (data != null ? _i33.SeatAssignmentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i34.SeatStatus?>()) {
      return (data != null ? _i34.SeatStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i35.SeatType?>()) {
      return (data != null ? _i35.SeatType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i36.ShiftTiming?>()) {
      return (data != null ? _i36.ShiftTiming.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i37.StudentStatus?>()) {
      return (data != null ? _i37.StudentStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i38.Greeting?>()) {
      return (data != null ? _i38.Greeting.fromJson(data) : null) as T;
    }
    try {
      return _i39.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i40.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.ApiResponse => 'ApiResponse',
      _i3.AuthResponse => 'AuthResponse',
      _i4.ForgotPasswordRequest => 'ForgotPasswordRequest',
      _i5.LoginRequest => 'LoginRequest',
      _i6.RefreshTokenRequest => 'RefreshTokenRequest',
      _i7.RegisterRequest => 'RegisterRequest',
      _i8.ResetPasswordRequest => 'ResetPasswordRequest',
      _i9.AuditLog => 'AuditLog',
      _i10.FeePlan => 'FeePlan',
      _i11.Floor => 'Floor',
      _i12.Invoice => 'Invoice',
      _i13.Library => 'Library',
      _i14.ManagerProfile => 'ManagerProfile',
      _i15.Notification => 'Notification',
      _i16.Payment => 'Payment',
      _i17.Seat => 'Seat',
      _i18.SeatAssignment => 'SeatAssignment',
      _i19.SeatReservation => 'SeatReservation',
      _i20.Section => 'Section',
      _i21.Student => 'Student',
      _i22.StudentMembership => 'StudentMembership',
      _i23.FeeDurationUnit => 'FeeDurationUnit',
      _i24.IdProofType => 'IdProofType',
      _i25.InvoiceStatus => 'InvoiceStatus',
      _i26.ManagerRole => 'ManagerRole',
      _i27.MembershipStatus => 'MembershipStatus',
      _i28.NotificationChannel => 'NotificationChannel',
      _i29.NotificationType => 'NotificationType',
      _i30.PaymentMethod => 'PaymentMethod',
      _i31.PaymentStatus => 'PaymentStatus',
      _i32.ReservationStatus => 'ReservationStatus',
      _i33.SeatAssignmentStatus => 'SeatAssignmentStatus',
      _i34.SeatStatus => 'SeatStatus',
      _i35.SeatType => 'SeatType',
      _i36.ShiftTiming => 'ShiftTiming',
      _i37.StudentStatus => 'StudentStatus',
      _i38.Greeting => 'Greeting',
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
      case _i2.ApiResponse():
        return 'ApiResponse';
      case _i3.AuthResponse():
        return 'AuthResponse';
      case _i4.ForgotPasswordRequest():
        return 'ForgotPasswordRequest';
      case _i5.LoginRequest():
        return 'LoginRequest';
      case _i6.RefreshTokenRequest():
        return 'RefreshTokenRequest';
      case _i7.RegisterRequest():
        return 'RegisterRequest';
      case _i8.ResetPasswordRequest():
        return 'ResetPasswordRequest';
      case _i9.AuditLog():
        return 'AuditLog';
      case _i10.FeePlan():
        return 'FeePlan';
      case _i11.Floor():
        return 'Floor';
      case _i12.Invoice():
        return 'Invoice';
      case _i13.Library():
        return 'Library';
      case _i14.ManagerProfile():
        return 'ManagerProfile';
      case _i15.Notification():
        return 'Notification';
      case _i16.Payment():
        return 'Payment';
      case _i17.Seat():
        return 'Seat';
      case _i18.SeatAssignment():
        return 'SeatAssignment';
      case _i19.SeatReservation():
        return 'SeatReservation';
      case _i20.Section():
        return 'Section';
      case _i21.Student():
        return 'Student';
      case _i22.StudentMembership():
        return 'StudentMembership';
      case _i23.FeeDurationUnit():
        return 'FeeDurationUnit';
      case _i24.IdProofType():
        return 'IdProofType';
      case _i25.InvoiceStatus():
        return 'InvoiceStatus';
      case _i26.ManagerRole():
        return 'ManagerRole';
      case _i27.MembershipStatus():
        return 'MembershipStatus';
      case _i28.NotificationChannel():
        return 'NotificationChannel';
      case _i29.NotificationType():
        return 'NotificationType';
      case _i30.PaymentMethod():
        return 'PaymentMethod';
      case _i31.PaymentStatus():
        return 'PaymentStatus';
      case _i32.ReservationStatus():
        return 'ReservationStatus';
      case _i33.SeatAssignmentStatus():
        return 'SeatAssignmentStatus';
      case _i34.SeatStatus():
        return 'SeatStatus';
      case _i35.SeatType():
        return 'SeatType';
      case _i36.ShiftTiming():
        return 'ShiftTiming';
      case _i37.StudentStatus():
        return 'StudentStatus';
      case _i38.Greeting():
        return 'Greeting';
    }
    className = _i39.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i40.Protocol().getClassNameForObject(data);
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
    if (dataClassName == 'ApiResponse') {
      return deserialize<_i2.ApiResponse>(data['data']);
    }
    if (dataClassName == 'AuthResponse') {
      return deserialize<_i3.AuthResponse>(data['data']);
    }
    if (dataClassName == 'ForgotPasswordRequest') {
      return deserialize<_i4.ForgotPasswordRequest>(data['data']);
    }
    if (dataClassName == 'LoginRequest') {
      return deserialize<_i5.LoginRequest>(data['data']);
    }
    if (dataClassName == 'RefreshTokenRequest') {
      return deserialize<_i6.RefreshTokenRequest>(data['data']);
    }
    if (dataClassName == 'RegisterRequest') {
      return deserialize<_i7.RegisterRequest>(data['data']);
    }
    if (dataClassName == 'ResetPasswordRequest') {
      return deserialize<_i8.ResetPasswordRequest>(data['data']);
    }
    if (dataClassName == 'AuditLog') {
      return deserialize<_i9.AuditLog>(data['data']);
    }
    if (dataClassName == 'FeePlan') {
      return deserialize<_i10.FeePlan>(data['data']);
    }
    if (dataClassName == 'Floor') {
      return deserialize<_i11.Floor>(data['data']);
    }
    if (dataClassName == 'Invoice') {
      return deserialize<_i12.Invoice>(data['data']);
    }
    if (dataClassName == 'Library') {
      return deserialize<_i13.Library>(data['data']);
    }
    if (dataClassName == 'ManagerProfile') {
      return deserialize<_i14.ManagerProfile>(data['data']);
    }
    if (dataClassName == 'Notification') {
      return deserialize<_i15.Notification>(data['data']);
    }
    if (dataClassName == 'Payment') {
      return deserialize<_i16.Payment>(data['data']);
    }
    if (dataClassName == 'Seat') {
      return deserialize<_i17.Seat>(data['data']);
    }
    if (dataClassName == 'SeatAssignment') {
      return deserialize<_i18.SeatAssignment>(data['data']);
    }
    if (dataClassName == 'SeatReservation') {
      return deserialize<_i19.SeatReservation>(data['data']);
    }
    if (dataClassName == 'Section') {
      return deserialize<_i20.Section>(data['data']);
    }
    if (dataClassName == 'Student') {
      return deserialize<_i21.Student>(data['data']);
    }
    if (dataClassName == 'StudentMembership') {
      return deserialize<_i22.StudentMembership>(data['data']);
    }
    if (dataClassName == 'FeeDurationUnit') {
      return deserialize<_i23.FeeDurationUnit>(data['data']);
    }
    if (dataClassName == 'IdProofType') {
      return deserialize<_i24.IdProofType>(data['data']);
    }
    if (dataClassName == 'InvoiceStatus') {
      return deserialize<_i25.InvoiceStatus>(data['data']);
    }
    if (dataClassName == 'ManagerRole') {
      return deserialize<_i26.ManagerRole>(data['data']);
    }
    if (dataClassName == 'MembershipStatus') {
      return deserialize<_i27.MembershipStatus>(data['data']);
    }
    if (dataClassName == 'NotificationChannel') {
      return deserialize<_i28.NotificationChannel>(data['data']);
    }
    if (dataClassName == 'NotificationType') {
      return deserialize<_i29.NotificationType>(data['data']);
    }
    if (dataClassName == 'PaymentMethod') {
      return deserialize<_i30.PaymentMethod>(data['data']);
    }
    if (dataClassName == 'PaymentStatus') {
      return deserialize<_i31.PaymentStatus>(data['data']);
    }
    if (dataClassName == 'ReservationStatus') {
      return deserialize<_i32.ReservationStatus>(data['data']);
    }
    if (dataClassName == 'SeatAssignmentStatus') {
      return deserialize<_i33.SeatAssignmentStatus>(data['data']);
    }
    if (dataClassName == 'SeatStatus') {
      return deserialize<_i34.SeatStatus>(data['data']);
    }
    if (dataClassName == 'SeatType') {
      return deserialize<_i35.SeatType>(data['data']);
    }
    if (dataClassName == 'ShiftTiming') {
      return deserialize<_i36.ShiftTiming>(data['data']);
    }
    if (dataClassName == 'StudentStatus') {
      return deserialize<_i37.StudentStatus>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i38.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i39.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i40.Protocol().deserializeByClassName(data);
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
      return _i39.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i40.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
