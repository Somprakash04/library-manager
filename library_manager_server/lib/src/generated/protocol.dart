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
import 'package:serverpod/protocol.dart' as _i2;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i3;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i4;
import 'dtos/auth/api_response.dart' as _i5;
import 'dtos/auth/auth_response.dart' as _i6;
import 'dtos/auth/forgot_password_request.dart' as _i7;
import 'dtos/auth/login_request.dart' as _i8;
import 'dtos/auth/refresh_token_request.dart' as _i9;
import 'dtos/auth/register_request.dart' as _i10;
import 'dtos/auth/reset_password_request.dart' as _i11;
import 'dtos/seat/assign_seat_request.dart' as _i12;
import 'dtos/seat/assignable_membership_info.dart' as _i13;
import 'dtos/seat/bulk_create_seats_request.dart' as _i14;
import 'dtos/seat/create_floor_request.dart' as _i15;
import 'dtos/seat/create_seat_request.dart' as _i16;
import 'dtos/seat/create_section_request.dart' as _i17;
import 'dtos/seat/floor_layout_response.dart' as _i18;
import 'dtos/seat/release_seat_request.dart' as _i19;
import 'dtos/seat/seat_assignment_info.dart' as _i20;
import 'dtos/seat/seat_detail_response.dart' as _i21;
import 'dtos/seat/seat_filter_request.dart' as _i22;
import 'dtos/seat/update_seat_request.dart' as _i23;
import 'entities/audit_log.dart' as _i24;
import 'entities/fee_plan.dart' as _i25;
import 'entities/floor.dart' as _i26;
import 'entities/invoice.dart' as _i27;
import 'entities/library.dart' as _i28;
import 'entities/manager_profile.dart' as _i29;
import 'entities/notification.dart' as _i30;
import 'entities/payment.dart' as _i31;
import 'entities/seat.dart' as _i32;
import 'entities/seat_assignment.dart' as _i33;
import 'entities/seat_reservation.dart' as _i34;
import 'entities/section.dart' as _i35;
import 'entities/student.dart' as _i36;
import 'entities/student_membership.dart' as _i37;
import 'enums/fee_duration_unit.dart' as _i38;
import 'enums/id_proof_type.dart' as _i39;
import 'enums/invoice_status.dart' as _i40;
import 'enums/manager_role.dart' as _i41;
import 'enums/membership_status.dart' as _i42;
import 'enums/notification_channel.dart' as _i43;
import 'enums/notification_type.dart' as _i44;
import 'enums/payment_method.dart' as _i45;
import 'enums/payment_status.dart' as _i46;
import 'enums/reservation_status.dart' as _i47;
import 'enums/seat_assignment_status.dart' as _i48;
import 'enums/seat_status.dart' as _i49;
import 'enums/seat_type.dart' as _i50;
import 'enums/shift_timing.dart' as _i51;
import 'enums/student_status.dart' as _i52;
import 'greetings/greeting.dart' as _i53;
import 'package:library_manager_server/src/generated/entities/floor.dart'
    as _i54;
import 'package:library_manager_server/src/generated/entities/section.dart'
    as _i55;
import 'package:library_manager_server/src/generated/entities/seat.dart'
    as _i56;
import 'package:library_manager_server/src/generated/dtos/seat/assignable_membership_info.dart'
    as _i57;
export 'dtos/auth/api_response.dart';
export 'dtos/auth/auth_response.dart';
export 'dtos/auth/forgot_password_request.dart';
export 'dtos/auth/login_request.dart';
export 'dtos/auth/refresh_token_request.dart';
export 'dtos/auth/register_request.dart';
export 'dtos/auth/reset_password_request.dart';
export 'dtos/seat/assign_seat_request.dart';
export 'dtos/seat/assignable_membership_info.dart';
export 'dtos/seat/bulk_create_seats_request.dart';
export 'dtos/seat/create_floor_request.dart';
export 'dtos/seat/create_seat_request.dart';
export 'dtos/seat/create_section_request.dart';
export 'dtos/seat/floor_layout_response.dart';
export 'dtos/seat/release_seat_request.dart';
export 'dtos/seat/seat_assignment_info.dart';
export 'dtos/seat/seat_detail_response.dart';
export 'dtos/seat/seat_filter_request.dart';
export 'dtos/seat/update_seat_request.dart';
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

class Protocol extends _i1.SerializationManagerServer {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static final List<_i2.TableDefinition> targetTableDefinitions = [
    _i2.TableDefinition(
      name: 'audit_logs',
      dartName: 'AuditLog',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'libraryId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'actorId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'action',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'entityName',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'entityId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'oldValuesJson',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'newValuesJson',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'ipAddress',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'userAgent',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'audit_logs_fk_0',
          columns: ['libraryId'],
          referenceTable: 'libraries',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'audit_logs_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_audit_library_entity',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'libraryId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'entityName',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_audit_created',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'fee_plans',
      dartName: 'FeePlan',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'libraryId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'durationUnit',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:FeeDurationUnit',
        ),
        _i2.ColumnDefinition(
          name: 'durationValue',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'baseAmount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'taxRatePercent',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _i2.ColumnDefinition(
          name: 'lateFeePerDay',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _i2.ColumnDefinition(
          name: 'gracePeriodDays',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '3',
        ),
        _i2.ColumnDefinition(
          name: 'includesLocker',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'shiftTiming',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ShiftTiming',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'deletedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'fee_plans_fk_0',
          columns: ['libraryId'],
          referenceTable: 'libraries',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'fee_plans_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_fee_plan_library',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'libraryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'floors',
      dartName: 'Floor',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'libraryId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'floorNumber',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'floors_fk_0',
          columns: ['libraryId'],
          referenceTable: 'libraries',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'floors_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'uq_library_floor_number',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'libraryId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'floorNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'invoices',
      dartName: 'Invoice',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'studentMembershipId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'invoiceNumber',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'billingPeriodStart',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'billingPeriodEnd',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'issueDate',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'dueDate',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'subtotal',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'discountAmount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _i2.ColumnDefinition(
          name: 'lateFeeAmount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _i2.ColumnDefinition(
          name: 'taxAmount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _i2.ColumnDefinition(
          name: 'totalAmount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'paidAmount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _i2.ColumnDefinition(
          name: 'balanceAmount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:InvoiceStatus',
        ),
        _i2.ColumnDefinition(
          name: 'pdfUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'invoices_fk_0',
          columns: ['studentMembershipId'],
          referenceTable: 'student_memberships',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'invoices_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'uq_invoice_number',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'invoiceNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_invoice_membership',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'studentMembershipId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_invoice_status_due',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'dueDate',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'libraries',
      dartName: 'Library',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'slug',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'email',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'phone',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'address',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'city',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'state',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'pincode',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'operatingHours',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'settingsJson',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'deletedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'libraries_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'uq_library_slug',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'manager_profiles',
      dartName: 'ManagerProfile',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'libraryId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'userId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'fullName',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'email',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'phone',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'role',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ManagerRole',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'lastLoginAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'deletedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'manager_profiles_fk_0',
          columns: ['libraryId'],
          referenceTable: 'libraries',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'manager_profiles_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'uq_manager_email',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'uq_manager_user_id',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_manager_library',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'libraryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'notifications',
      dartName: 'Notification',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'libraryId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'studentId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'title',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'message',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'notificationType',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:NotificationType',
        ),
        _i2.ColumnDefinition(
          name: 'channel',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:NotificationChannel',
        ),
        _i2.ColumnDefinition(
          name: 'isRead',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'sentAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'readAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'notifications_fk_0',
          columns: ['libraryId'],
          referenceTable: 'libraries',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'notifications_fk_1',
          columns: ['studentId'],
          referenceTable: 'students',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'notifications_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_notification_student',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'studentId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'isRead',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_notification_library',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'libraryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'payments',
      dartName: 'Payment',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'invoiceId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'receiptNumber',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'amount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'paymentMethod',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PaymentMethod',
        ),
        _i2.ColumnDefinition(
          name: 'transactionReferenceId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'razorpayOrderId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'razorpayPaymentId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'razorpaySignature',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PaymentStatus',
        ),
        _i2.ColumnDefinition(
          name: 'paymentDate',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'notes',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'collectedByManagerId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'payments_fk_0',
          columns: ['invoiceId'],
          referenceTable: 'invoices',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'payments_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'uq_receipt_number',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'receiptNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_payment_invoice',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'invoiceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_payment_razorpay_order',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'razorpayOrderId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'seat_assignments',
      dartName: 'SeatAssignment',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'seatId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'studentMembershipId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'assignedFrom',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'assignedUntil',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'shiftTiming',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ShiftTiming',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SeatAssignmentStatus',
        ),
        _i2.ColumnDefinition(
          name: 'notes',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'seat_assignments_fk_0',
          columns: ['seatId'],
          referenceTable: 'seats',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'seat_assignments_fk_1',
          columns: ['studentMembershipId'],
          referenceTable: 'student_memberships',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'seat_assignments_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_assignment_seat_status',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'seatId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'shiftTiming',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_assignment_membership',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'studentMembershipId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'seat_reservations',
      dartName: 'SeatReservation',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'seatId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'studentId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'reservedFrom',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'reservedUntil',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'expiresAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'reservationTokenFee',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ReservationStatus',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'seat_reservations_fk_0',
          columns: ['seatId'],
          referenceTable: 'seats',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'seat_reservations_fk_1',
          columns: ['studentId'],
          referenceTable: 'students',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'seat_reservations_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_reservation_seat',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'seatId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_reservation_student',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'studentId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_reservation_expires',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'seats',
      dartName: 'Seat',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'sectionId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'seatNumber',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'rowIndex',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'colIndex',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'seatType',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SeatType',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SeatStatus',
        ),
        _i2.ColumnDefinition(
          name: 'hasPowerSocket',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'hasLocker',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'seats_fk_0',
          columns: ['sectionId'],
          referenceTable: 'sections',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'seats_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'uq_section_seat_number',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'sectionId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'seatNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_seat_status',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'sections',
      dartName: 'Section',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'floorId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'sectionType',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'gridRows',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'gridColumns',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'sections_fk_0',
          columns: ['floorId'],
          referenceTable: 'floors',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'sections_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_section_floor',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'floorId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'student_memberships',
      dartName: 'StudentMembership',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'studentId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'feePlanId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'startDate',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'endDate',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'nextBillingDate',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'agreedAmount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'discountAmount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _i2.ColumnDefinition(
          name: 'discountReason',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MembershipStatus',
        ),
        _i2.ColumnDefinition(
          name: 'autoRenew',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'student_memberships_fk_0',
          columns: ['studentId'],
          referenceTable: 'students',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'student_memberships_fk_1',
          columns: ['feePlanId'],
          referenceTable: 'fee_plans',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'student_memberships_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_membership_student',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'studentId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_membership_status',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_membership_next_billing',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'nextBillingDate',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'students',
      dartName: 'Student',
      schema: 'public',
      module: 'library_manager',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
          columnDefault: 'gen_random_uuid()',
        ),
        _i2.ColumnDefinition(
          name: 'libraryId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'fullName',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'email',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'phone',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'alternatePhone',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'idProofType',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:IdProofType',
        ),
        _i2.ColumnDefinition(
          name: 'idProofNumber',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'idProofDocumentUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'avatarUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'permanentAddress',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'emergencyContactName',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'emergencyContactPhone',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:StudentStatus',
        ),
        _i2.ColumnDefinition(
          name: 'registeredAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'deletedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'students_fk_0',
          columns: ['libraryId'],
          referenceTable: 'libraries',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'students_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'uq_student_email_library',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'libraryId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'uq_student_phone_library',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'libraryId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'phone',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'idx_student_status',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    ..._i3.Protocol.targetTableDefinitions,
    ..._i4.Protocol.targetTableDefinitions,
    ..._i2.Protocol.targetTableDefinitions,
  ];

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

    if (t == _i5.ApiResponse) {
      return _i5.ApiResponse.fromJson(data) as T;
    }
    if (t == _i6.AuthResponse) {
      return _i6.AuthResponse.fromJson(data) as T;
    }
    if (t == _i7.ForgotPasswordRequest) {
      return _i7.ForgotPasswordRequest.fromJson(data) as T;
    }
    if (t == _i8.LoginRequest) {
      return _i8.LoginRequest.fromJson(data) as T;
    }
    if (t == _i9.RefreshTokenRequest) {
      return _i9.RefreshTokenRequest.fromJson(data) as T;
    }
    if (t == _i10.RegisterRequest) {
      return _i10.RegisterRequest.fromJson(data) as T;
    }
    if (t == _i11.ResetPasswordRequest) {
      return _i11.ResetPasswordRequest.fromJson(data) as T;
    }
    if (t == _i12.AssignSeatRequest) {
      return _i12.AssignSeatRequest.fromJson(data) as T;
    }
    if (t == _i13.AssignableMembershipInfo) {
      return _i13.AssignableMembershipInfo.fromJson(data) as T;
    }
    if (t == _i14.BulkCreateSeatsRequest) {
      return _i14.BulkCreateSeatsRequest.fromJson(data) as T;
    }
    if (t == _i15.CreateFloorRequest) {
      return _i15.CreateFloorRequest.fromJson(data) as T;
    }
    if (t == _i16.CreateSeatRequest) {
      return _i16.CreateSeatRequest.fromJson(data) as T;
    }
    if (t == _i17.CreateSectionRequest) {
      return _i17.CreateSectionRequest.fromJson(data) as T;
    }
    if (t == _i18.FloorLayoutResponse) {
      return _i18.FloorLayoutResponse.fromJson(data) as T;
    }
    if (t == _i19.ReleaseSeatRequest) {
      return _i19.ReleaseSeatRequest.fromJson(data) as T;
    }
    if (t == _i20.SeatAssignmentInfo) {
      return _i20.SeatAssignmentInfo.fromJson(data) as T;
    }
    if (t == _i21.SeatDetailResponse) {
      return _i21.SeatDetailResponse.fromJson(data) as T;
    }
    if (t == _i22.SeatFilterRequest) {
      return _i22.SeatFilterRequest.fromJson(data) as T;
    }
    if (t == _i23.UpdateSeatRequest) {
      return _i23.UpdateSeatRequest.fromJson(data) as T;
    }
    if (t == _i24.AuditLog) {
      return _i24.AuditLog.fromJson(data) as T;
    }
    if (t == _i25.FeePlan) {
      return _i25.FeePlan.fromJson(data) as T;
    }
    if (t == _i26.Floor) {
      return _i26.Floor.fromJson(data) as T;
    }
    if (t == _i27.Invoice) {
      return _i27.Invoice.fromJson(data) as T;
    }
    if (t == _i28.Library) {
      return _i28.Library.fromJson(data) as T;
    }
    if (t == _i29.ManagerProfile) {
      return _i29.ManagerProfile.fromJson(data) as T;
    }
    if (t == _i30.Notification) {
      return _i30.Notification.fromJson(data) as T;
    }
    if (t == _i31.Payment) {
      return _i31.Payment.fromJson(data) as T;
    }
    if (t == _i32.Seat) {
      return _i32.Seat.fromJson(data) as T;
    }
    if (t == _i33.SeatAssignment) {
      return _i33.SeatAssignment.fromJson(data) as T;
    }
    if (t == _i34.SeatReservation) {
      return _i34.SeatReservation.fromJson(data) as T;
    }
    if (t == _i35.Section) {
      return _i35.Section.fromJson(data) as T;
    }
    if (t == _i36.Student) {
      return _i36.Student.fromJson(data) as T;
    }
    if (t == _i37.StudentMembership) {
      return _i37.StudentMembership.fromJson(data) as T;
    }
    if (t == _i38.FeeDurationUnit) {
      return _i38.FeeDurationUnit.fromJson(data) as T;
    }
    if (t == _i39.IdProofType) {
      return _i39.IdProofType.fromJson(data) as T;
    }
    if (t == _i40.InvoiceStatus) {
      return _i40.InvoiceStatus.fromJson(data) as T;
    }
    if (t == _i41.ManagerRole) {
      return _i41.ManagerRole.fromJson(data) as T;
    }
    if (t == _i42.MembershipStatus) {
      return _i42.MembershipStatus.fromJson(data) as T;
    }
    if (t == _i43.NotificationChannel) {
      return _i43.NotificationChannel.fromJson(data) as T;
    }
    if (t == _i44.NotificationType) {
      return _i44.NotificationType.fromJson(data) as T;
    }
    if (t == _i45.PaymentMethod) {
      return _i45.PaymentMethod.fromJson(data) as T;
    }
    if (t == _i46.PaymentStatus) {
      return _i46.PaymentStatus.fromJson(data) as T;
    }
    if (t == _i47.ReservationStatus) {
      return _i47.ReservationStatus.fromJson(data) as T;
    }
    if (t == _i48.SeatAssignmentStatus) {
      return _i48.SeatAssignmentStatus.fromJson(data) as T;
    }
    if (t == _i49.SeatStatus) {
      return _i49.SeatStatus.fromJson(data) as T;
    }
    if (t == _i50.SeatType) {
      return _i50.SeatType.fromJson(data) as T;
    }
    if (t == _i51.ShiftTiming) {
      return _i51.ShiftTiming.fromJson(data) as T;
    }
    if (t == _i52.StudentStatus) {
      return _i52.StudentStatus.fromJson(data) as T;
    }
    if (t == _i53.Greeting) {
      return _i53.Greeting.fromJson(data) as T;
    }
    if (t == _i1.getType<_i5.ApiResponse?>()) {
      return (data != null ? _i5.ApiResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.AuthResponse?>()) {
      return (data != null ? _i6.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.ForgotPasswordRequest?>()) {
      return (data != null ? _i7.ForgotPasswordRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i8.LoginRequest?>()) {
      return (data != null ? _i8.LoginRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.RefreshTokenRequest?>()) {
      return (data != null ? _i9.RefreshTokenRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i10.RegisterRequest?>()) {
      return (data != null ? _i10.RegisterRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.ResetPasswordRequest?>()) {
      return (data != null ? _i11.ResetPasswordRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i12.AssignSeatRequest?>()) {
      return (data != null ? _i12.AssignSeatRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.AssignableMembershipInfo?>()) {
      return (data != null
              ? _i13.AssignableMembershipInfo.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i14.BulkCreateSeatsRequest?>()) {
      return (data != null ? _i14.BulkCreateSeatsRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i15.CreateFloorRequest?>()) {
      return (data != null ? _i15.CreateFloorRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i16.CreateSeatRequest?>()) {
      return (data != null ? _i16.CreateSeatRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.CreateSectionRequest?>()) {
      return (data != null ? _i17.CreateSectionRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i18.FloorLayoutResponse?>()) {
      return (data != null ? _i18.FloorLayoutResponse.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i19.ReleaseSeatRequest?>()) {
      return (data != null ? _i19.ReleaseSeatRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i20.SeatAssignmentInfo?>()) {
      return (data != null ? _i20.SeatAssignmentInfo.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i21.SeatDetailResponse?>()) {
      return (data != null ? _i21.SeatDetailResponse.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.SeatFilterRequest?>()) {
      return (data != null ? _i22.SeatFilterRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.UpdateSeatRequest?>()) {
      return (data != null ? _i23.UpdateSeatRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.AuditLog?>()) {
      return (data != null ? _i24.AuditLog.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.FeePlan?>()) {
      return (data != null ? _i25.FeePlan.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i26.Floor?>()) {
      return (data != null ? _i26.Floor.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.Invoice?>()) {
      return (data != null ? _i27.Invoice.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i28.Library?>()) {
      return (data != null ? _i28.Library.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i29.ManagerProfile?>()) {
      return (data != null ? _i29.ManagerProfile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i30.Notification?>()) {
      return (data != null ? _i30.Notification.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i31.Payment?>()) {
      return (data != null ? _i31.Payment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.Seat?>()) {
      return (data != null ? _i32.Seat.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i33.SeatAssignment?>()) {
      return (data != null ? _i33.SeatAssignment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i34.SeatReservation?>()) {
      return (data != null ? _i34.SeatReservation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i35.Section?>()) {
      return (data != null ? _i35.Section.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i36.Student?>()) {
      return (data != null ? _i36.Student.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i37.StudentMembership?>()) {
      return (data != null ? _i37.StudentMembership.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i38.FeeDurationUnit?>()) {
      return (data != null ? _i38.FeeDurationUnit.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i39.IdProofType?>()) {
      return (data != null ? _i39.IdProofType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i40.InvoiceStatus?>()) {
      return (data != null ? _i40.InvoiceStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i41.ManagerRole?>()) {
      return (data != null ? _i41.ManagerRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i42.MembershipStatus?>()) {
      return (data != null ? _i42.MembershipStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i43.NotificationChannel?>()) {
      return (data != null ? _i43.NotificationChannel.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i44.NotificationType?>()) {
      return (data != null ? _i44.NotificationType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i45.PaymentMethod?>()) {
      return (data != null ? _i45.PaymentMethod.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i46.PaymentStatus?>()) {
      return (data != null ? _i46.PaymentStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i47.ReservationStatus?>()) {
      return (data != null ? _i47.ReservationStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i48.SeatAssignmentStatus?>()) {
      return (data != null ? _i48.SeatAssignmentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i49.SeatStatus?>()) {
      return (data != null ? _i49.SeatStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i50.SeatType?>()) {
      return (data != null ? _i50.SeatType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i51.ShiftTiming?>()) {
      return (data != null ? _i51.ShiftTiming.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i52.StudentStatus?>()) {
      return (data != null ? _i52.StudentStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i53.Greeting?>()) {
      return (data != null ? _i53.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<_i26.Floor>) {
      return (data as List).map((e) => deserialize<_i26.Floor>(e)).toList()
          as T;
    }
    if (t == List<_i35.Section>) {
      return (data as List).map((e) => deserialize<_i35.Section>(e)).toList()
          as T;
    }
    if (t == List<_i21.SeatDetailResponse>) {
      return (data as List)
              .map((e) => deserialize<_i21.SeatDetailResponse>(e))
              .toList()
          as T;
    }
    if (t == List<_i20.SeatAssignmentInfo>) {
      return (data as List)
              .map((e) => deserialize<_i20.SeatAssignmentInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_i54.Floor>) {
      return (data as List).map((e) => deserialize<_i54.Floor>(e)).toList()
          as T;
    }
    if (t == List<_i55.Section>) {
      return (data as List).map((e) => deserialize<_i55.Section>(e)).toList()
          as T;
    }
    if (t == List<_i56.Seat>) {
      return (data as List).map((e) => deserialize<_i56.Seat>(e)).toList() as T;
    }
    if (t == List<_i57.AssignableMembershipInfo>) {
      return (data as List)
              .map((e) => deserialize<_i57.AssignableMembershipInfo>(e))
              .toList()
          as T;
    }
    try {
      return _i3.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i4.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i2.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i5.ApiResponse => 'ApiResponse',
      _i6.AuthResponse => 'AuthResponse',
      _i7.ForgotPasswordRequest => 'ForgotPasswordRequest',
      _i8.LoginRequest => 'LoginRequest',
      _i9.RefreshTokenRequest => 'RefreshTokenRequest',
      _i10.RegisterRequest => 'RegisterRequest',
      _i11.ResetPasswordRequest => 'ResetPasswordRequest',
      _i12.AssignSeatRequest => 'AssignSeatRequest',
      _i13.AssignableMembershipInfo => 'AssignableMembershipInfo',
      _i14.BulkCreateSeatsRequest => 'BulkCreateSeatsRequest',
      _i15.CreateFloorRequest => 'CreateFloorRequest',
      _i16.CreateSeatRequest => 'CreateSeatRequest',
      _i17.CreateSectionRequest => 'CreateSectionRequest',
      _i18.FloorLayoutResponse => 'FloorLayoutResponse',
      _i19.ReleaseSeatRequest => 'ReleaseSeatRequest',
      _i20.SeatAssignmentInfo => 'SeatAssignmentInfo',
      _i21.SeatDetailResponse => 'SeatDetailResponse',
      _i22.SeatFilterRequest => 'SeatFilterRequest',
      _i23.UpdateSeatRequest => 'UpdateSeatRequest',
      _i24.AuditLog => 'AuditLog',
      _i25.FeePlan => 'FeePlan',
      _i26.Floor => 'Floor',
      _i27.Invoice => 'Invoice',
      _i28.Library => 'Library',
      _i29.ManagerProfile => 'ManagerProfile',
      _i30.Notification => 'Notification',
      _i31.Payment => 'Payment',
      _i32.Seat => 'Seat',
      _i33.SeatAssignment => 'SeatAssignment',
      _i34.SeatReservation => 'SeatReservation',
      _i35.Section => 'Section',
      _i36.Student => 'Student',
      _i37.StudentMembership => 'StudentMembership',
      _i38.FeeDurationUnit => 'FeeDurationUnit',
      _i39.IdProofType => 'IdProofType',
      _i40.InvoiceStatus => 'InvoiceStatus',
      _i41.ManagerRole => 'ManagerRole',
      _i42.MembershipStatus => 'MembershipStatus',
      _i43.NotificationChannel => 'NotificationChannel',
      _i44.NotificationType => 'NotificationType',
      _i45.PaymentMethod => 'PaymentMethod',
      _i46.PaymentStatus => 'PaymentStatus',
      _i47.ReservationStatus => 'ReservationStatus',
      _i48.SeatAssignmentStatus => 'SeatAssignmentStatus',
      _i49.SeatStatus => 'SeatStatus',
      _i50.SeatType => 'SeatType',
      _i51.ShiftTiming => 'ShiftTiming',
      _i52.StudentStatus => 'StudentStatus',
      _i53.Greeting => 'Greeting',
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
      case _i5.ApiResponse():
        return 'ApiResponse';
      case _i6.AuthResponse():
        return 'AuthResponse';
      case _i7.ForgotPasswordRequest():
        return 'ForgotPasswordRequest';
      case _i8.LoginRequest():
        return 'LoginRequest';
      case _i9.RefreshTokenRequest():
        return 'RefreshTokenRequest';
      case _i10.RegisterRequest():
        return 'RegisterRequest';
      case _i11.ResetPasswordRequest():
        return 'ResetPasswordRequest';
      case _i12.AssignSeatRequest():
        return 'AssignSeatRequest';
      case _i13.AssignableMembershipInfo():
        return 'AssignableMembershipInfo';
      case _i14.BulkCreateSeatsRequest():
        return 'BulkCreateSeatsRequest';
      case _i15.CreateFloorRequest():
        return 'CreateFloorRequest';
      case _i16.CreateSeatRequest():
        return 'CreateSeatRequest';
      case _i17.CreateSectionRequest():
        return 'CreateSectionRequest';
      case _i18.FloorLayoutResponse():
        return 'FloorLayoutResponse';
      case _i19.ReleaseSeatRequest():
        return 'ReleaseSeatRequest';
      case _i20.SeatAssignmentInfo():
        return 'SeatAssignmentInfo';
      case _i21.SeatDetailResponse():
        return 'SeatDetailResponse';
      case _i22.SeatFilterRequest():
        return 'SeatFilterRequest';
      case _i23.UpdateSeatRequest():
        return 'UpdateSeatRequest';
      case _i24.AuditLog():
        return 'AuditLog';
      case _i25.FeePlan():
        return 'FeePlan';
      case _i26.Floor():
        return 'Floor';
      case _i27.Invoice():
        return 'Invoice';
      case _i28.Library():
        return 'Library';
      case _i29.ManagerProfile():
        return 'ManagerProfile';
      case _i30.Notification():
        return 'Notification';
      case _i31.Payment():
        return 'Payment';
      case _i32.Seat():
        return 'Seat';
      case _i33.SeatAssignment():
        return 'SeatAssignment';
      case _i34.SeatReservation():
        return 'SeatReservation';
      case _i35.Section():
        return 'Section';
      case _i36.Student():
        return 'Student';
      case _i37.StudentMembership():
        return 'StudentMembership';
      case _i38.FeeDurationUnit():
        return 'FeeDurationUnit';
      case _i39.IdProofType():
        return 'IdProofType';
      case _i40.InvoiceStatus():
        return 'InvoiceStatus';
      case _i41.ManagerRole():
        return 'ManagerRole';
      case _i42.MembershipStatus():
        return 'MembershipStatus';
      case _i43.NotificationChannel():
        return 'NotificationChannel';
      case _i44.NotificationType():
        return 'NotificationType';
      case _i45.PaymentMethod():
        return 'PaymentMethod';
      case _i46.PaymentStatus():
        return 'PaymentStatus';
      case _i47.ReservationStatus():
        return 'ReservationStatus';
      case _i48.SeatAssignmentStatus():
        return 'SeatAssignmentStatus';
      case _i49.SeatStatus():
        return 'SeatStatus';
      case _i50.SeatType():
        return 'SeatType';
      case _i51.ShiftTiming():
        return 'ShiftTiming';
      case _i52.StudentStatus():
        return 'StudentStatus';
      case _i53.Greeting():
        return 'Greeting';
    }
    className = _i2.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod.$className';
    }
    className = _i3.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i4.Protocol().getClassNameForObject(data);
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
      return deserialize<_i5.ApiResponse>(data['data']);
    }
    if (dataClassName == 'AuthResponse') {
      return deserialize<_i6.AuthResponse>(data['data']);
    }
    if (dataClassName == 'ForgotPasswordRequest') {
      return deserialize<_i7.ForgotPasswordRequest>(data['data']);
    }
    if (dataClassName == 'LoginRequest') {
      return deserialize<_i8.LoginRequest>(data['data']);
    }
    if (dataClassName == 'RefreshTokenRequest') {
      return deserialize<_i9.RefreshTokenRequest>(data['data']);
    }
    if (dataClassName == 'RegisterRequest') {
      return deserialize<_i10.RegisterRequest>(data['data']);
    }
    if (dataClassName == 'ResetPasswordRequest') {
      return deserialize<_i11.ResetPasswordRequest>(data['data']);
    }
    if (dataClassName == 'AssignSeatRequest') {
      return deserialize<_i12.AssignSeatRequest>(data['data']);
    }
    if (dataClassName == 'AssignableMembershipInfo') {
      return deserialize<_i13.AssignableMembershipInfo>(data['data']);
    }
    if (dataClassName == 'BulkCreateSeatsRequest') {
      return deserialize<_i14.BulkCreateSeatsRequest>(data['data']);
    }
    if (dataClassName == 'CreateFloorRequest') {
      return deserialize<_i15.CreateFloorRequest>(data['data']);
    }
    if (dataClassName == 'CreateSeatRequest') {
      return deserialize<_i16.CreateSeatRequest>(data['data']);
    }
    if (dataClassName == 'CreateSectionRequest') {
      return deserialize<_i17.CreateSectionRequest>(data['data']);
    }
    if (dataClassName == 'FloorLayoutResponse') {
      return deserialize<_i18.FloorLayoutResponse>(data['data']);
    }
    if (dataClassName == 'ReleaseSeatRequest') {
      return deserialize<_i19.ReleaseSeatRequest>(data['data']);
    }
    if (dataClassName == 'SeatAssignmentInfo') {
      return deserialize<_i20.SeatAssignmentInfo>(data['data']);
    }
    if (dataClassName == 'SeatDetailResponse') {
      return deserialize<_i21.SeatDetailResponse>(data['data']);
    }
    if (dataClassName == 'SeatFilterRequest') {
      return deserialize<_i22.SeatFilterRequest>(data['data']);
    }
    if (dataClassName == 'UpdateSeatRequest') {
      return deserialize<_i23.UpdateSeatRequest>(data['data']);
    }
    if (dataClassName == 'AuditLog') {
      return deserialize<_i24.AuditLog>(data['data']);
    }
    if (dataClassName == 'FeePlan') {
      return deserialize<_i25.FeePlan>(data['data']);
    }
    if (dataClassName == 'Floor') {
      return deserialize<_i26.Floor>(data['data']);
    }
    if (dataClassName == 'Invoice') {
      return deserialize<_i27.Invoice>(data['data']);
    }
    if (dataClassName == 'Library') {
      return deserialize<_i28.Library>(data['data']);
    }
    if (dataClassName == 'ManagerProfile') {
      return deserialize<_i29.ManagerProfile>(data['data']);
    }
    if (dataClassName == 'Notification') {
      return deserialize<_i30.Notification>(data['data']);
    }
    if (dataClassName == 'Payment') {
      return deserialize<_i31.Payment>(data['data']);
    }
    if (dataClassName == 'Seat') {
      return deserialize<_i32.Seat>(data['data']);
    }
    if (dataClassName == 'SeatAssignment') {
      return deserialize<_i33.SeatAssignment>(data['data']);
    }
    if (dataClassName == 'SeatReservation') {
      return deserialize<_i34.SeatReservation>(data['data']);
    }
    if (dataClassName == 'Section') {
      return deserialize<_i35.Section>(data['data']);
    }
    if (dataClassName == 'Student') {
      return deserialize<_i36.Student>(data['data']);
    }
    if (dataClassName == 'StudentMembership') {
      return deserialize<_i37.StudentMembership>(data['data']);
    }
    if (dataClassName == 'FeeDurationUnit') {
      return deserialize<_i38.FeeDurationUnit>(data['data']);
    }
    if (dataClassName == 'IdProofType') {
      return deserialize<_i39.IdProofType>(data['data']);
    }
    if (dataClassName == 'InvoiceStatus') {
      return deserialize<_i40.InvoiceStatus>(data['data']);
    }
    if (dataClassName == 'ManagerRole') {
      return deserialize<_i41.ManagerRole>(data['data']);
    }
    if (dataClassName == 'MembershipStatus') {
      return deserialize<_i42.MembershipStatus>(data['data']);
    }
    if (dataClassName == 'NotificationChannel') {
      return deserialize<_i43.NotificationChannel>(data['data']);
    }
    if (dataClassName == 'NotificationType') {
      return deserialize<_i44.NotificationType>(data['data']);
    }
    if (dataClassName == 'PaymentMethod') {
      return deserialize<_i45.PaymentMethod>(data['data']);
    }
    if (dataClassName == 'PaymentStatus') {
      return deserialize<_i46.PaymentStatus>(data['data']);
    }
    if (dataClassName == 'ReservationStatus') {
      return deserialize<_i47.ReservationStatus>(data['data']);
    }
    if (dataClassName == 'SeatAssignmentStatus') {
      return deserialize<_i48.SeatAssignmentStatus>(data['data']);
    }
    if (dataClassName == 'SeatStatus') {
      return deserialize<_i49.SeatStatus>(data['data']);
    }
    if (dataClassName == 'SeatType') {
      return deserialize<_i50.SeatType>(data['data']);
    }
    if (dataClassName == 'ShiftTiming') {
      return deserialize<_i51.ShiftTiming>(data['data']);
    }
    if (dataClassName == 'StudentStatus') {
      return deserialize<_i52.StudentStatus>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i53.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _i2.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i3.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i4.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _i1.Table? getTableForType(Type t) {
    {
      var table = _i3.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i4.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i2.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i24.AuditLog:
        return _i24.AuditLog.t;
      case _i25.FeePlan:
        return _i25.FeePlan.t;
      case _i26.Floor:
        return _i26.Floor.t;
      case _i27.Invoice:
        return _i27.Invoice.t;
      case _i28.Library:
        return _i28.Library.t;
      case _i29.ManagerProfile:
        return _i29.ManagerProfile.t;
      case _i30.Notification:
        return _i30.Notification.t;
      case _i31.Payment:
        return _i31.Payment.t;
      case _i32.Seat:
        return _i32.Seat.t;
      case _i33.SeatAssignment:
        return _i33.SeatAssignment.t;
      case _i34.SeatReservation:
        return _i34.SeatReservation.t;
      case _i35.Section:
        return _i35.Section.t;
      case _i36.Student:
        return _i36.Student.t;
      case _i37.StudentMembership:
        return _i37.StudentMembership.t;
    }
    return null;
  }

  @override
  List<_i2.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'library_manager';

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
      return _i3.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i4.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
