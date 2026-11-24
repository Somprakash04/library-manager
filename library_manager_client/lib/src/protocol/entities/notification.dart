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
import '../entities/student.dart' as _i3;
import '../enums/notification_type.dart' as _i4;
import '../enums/notification_channel.dart' as _i5;
import 'package:library_manager_client/src/protocol/protocol.dart' as _i6;

abstract class Notification implements _i1.SerializableModel {
  Notification._({
    _i1.UuidValue? id,
    required this.libraryId,
    this.branch,
    this.studentId,
    this.student,
    required this.title,
    required this.message,
    required this.notificationType,
    required this.channel,
    bool? isRead,
    this.sentAt,
    this.readAt,
    required this.createdAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       isRead = isRead ?? false;

  factory Notification({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    _i1.UuidValue? studentId,
    _i3.Student? student,
    required String title,
    required String message,
    required _i4.NotificationType notificationType,
    required _i5.NotificationChannel channel,
    bool? isRead,
    DateTime? sentAt,
    DateTime? readAt,
    required DateTime createdAt,
  }) = _NotificationImpl;

  factory Notification.fromJson(Map<String, dynamic> jsonSerialization) {
    return Notification(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      libraryId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['libraryId'],
      ),
      branch: jsonSerialization['branch'] == null
          ? null
          : _i6.Protocol().deserialize<_i2.Library>(
              jsonSerialization['branch'],
            ),
      studentId: jsonSerialization['studentId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['studentId']),
      student: jsonSerialization['student'] == null
          ? null
          : _i6.Protocol().deserialize<_i3.Student>(
              jsonSerialization['student'],
            ),
      title: jsonSerialization['title'] as String,
      message: jsonSerialization['message'] as String,
      notificationType: _i4.NotificationType.fromJson(
        (jsonSerialization['notificationType'] as String),
      ),
      channel: _i5.NotificationChannel.fromJson(
        (jsonSerialization['channel'] as String),
      ),
      isRead: jsonSerialization['isRead'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
      sentAt: jsonSerialization['sentAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
      readAt: jsonSerialization['readAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['readAt']),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The id of the object.
  _i1.UuidValue id;

  _i1.UuidValue libraryId;

  _i2.Library? branch;

  _i1.UuidValue? studentId;

  _i3.Student? student;

  String title;

  String message;

  _i4.NotificationType notificationType;

  _i5.NotificationChannel channel;

  bool isRead;

  DateTime? sentAt;

  DateTime? readAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [Notification]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Notification copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    _i2.Library? branch,
    _i1.UuidValue? studentId,
    _i3.Student? student,
    String? title,
    String? message,
    _i4.NotificationType? notificationType,
    _i5.NotificationChannel? channel,
    bool? isRead,
    DateTime? sentAt,
    DateTime? readAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Notification',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJson(),
      if (studentId != null) 'studentId': studentId?.toJson(),
      if (student != null) 'student': student?.toJson(),
      'title': title,
      'message': message,
      'notificationType': notificationType.toJson(),
      'channel': channel.toJson(),
      'isRead': isRead,
      if (sentAt != null) 'sentAt': sentAt?.toJson(),
      if (readAt != null) 'readAt': readAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationImpl extends Notification {
  _NotificationImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    _i1.UuidValue? studentId,
    _i3.Student? student,
    required String title,
    required String message,
    required _i4.NotificationType notificationType,
    required _i5.NotificationChannel channel,
    bool? isRead,
    DateTime? sentAt,
    DateTime? readAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         libraryId: libraryId,
         branch: branch,
         studentId: studentId,
         student: student,
         title: title,
         message: message,
         notificationType: notificationType,
         channel: channel,
         isRead: isRead,
         sentAt: sentAt,
         readAt: readAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Notification]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Notification copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    Object? branch = _Undefined,
    Object? studentId = _Undefined,
    Object? student = _Undefined,
    String? title,
    String? message,
    _i4.NotificationType? notificationType,
    _i5.NotificationChannel? channel,
    bool? isRead,
    Object? sentAt = _Undefined,
    Object? readAt = _Undefined,
    DateTime? createdAt,
  }) {
    return Notification(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      branch: branch is _i2.Library? ? branch : this.branch?.copyWith(),
      studentId: studentId is _i1.UuidValue? ? studentId : this.studentId,
      student: student is _i3.Student? ? student : this.student?.copyWith(),
      title: title ?? this.title,
      message: message ?? this.message,
      notificationType: notificationType ?? this.notificationType,
      channel: channel ?? this.channel,
      isRead: isRead ?? this.isRead,
      sentAt: sentAt is DateTime? ? sentAt : this.sentAt,
      readAt: readAt is DateTime? ? readAt : this.readAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
