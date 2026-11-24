BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "audit_logs" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "libraryId" uuid NOT NULL,
    "actorId" uuid NOT NULL,
    "action" text NOT NULL,
    "entityName" text NOT NULL,
    "entityId" uuid,
    "oldValuesJson" text,
    "newValuesJson" text,
    "ipAddress" text,
    "userAgent" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "idx_audit_library_entity" ON "audit_logs" USING btree ("libraryId", "entityName");
CREATE INDEX "idx_audit_created" ON "audit_logs" USING btree ("createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "fee_plans" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "libraryId" uuid NOT NULL,
    "name" text NOT NULL,
    "durationUnit" text NOT NULL,
    "durationValue" bigint NOT NULL,
    "baseAmount" double precision NOT NULL,
    "taxRatePercent" double precision NOT NULL DEFAULT 0.0,
    "lateFeePerDay" double precision NOT NULL DEFAULT 0.0,
    "gracePeriodDays" bigint NOT NULL DEFAULT 3,
    "includesLocker" boolean NOT NULL DEFAULT false,
    "shiftTiming" text NOT NULL,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "deletedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "idx_fee_plan_library" ON "fee_plans" USING btree ("libraryId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "floors" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "libraryId" uuid NOT NULL,
    "name" text NOT NULL,
    "floorNumber" bigint NOT NULL,
    "description" text,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "uq_library_floor_number" ON "floors" USING btree ("libraryId", "floorNumber");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "invoices" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "studentMembershipId" uuid NOT NULL,
    "invoiceNumber" text NOT NULL,
    "billingPeriodStart" timestamp without time zone NOT NULL,
    "billingPeriodEnd" timestamp without time zone NOT NULL,
    "issueDate" timestamp without time zone NOT NULL,
    "dueDate" timestamp without time zone NOT NULL,
    "subtotal" double precision NOT NULL,
    "discountAmount" double precision NOT NULL DEFAULT 0.0,
    "lateFeeAmount" double precision NOT NULL DEFAULT 0.0,
    "taxAmount" double precision NOT NULL DEFAULT 0.0,
    "totalAmount" double precision NOT NULL,
    "paidAmount" double precision NOT NULL DEFAULT 0.0,
    "balanceAmount" double precision NOT NULL,
    "status" text NOT NULL,
    "pdfUrl" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "uq_invoice_number" ON "invoices" USING btree ("invoiceNumber");
CREATE INDEX "idx_invoice_membership" ON "invoices" USING btree ("studentMembershipId");
CREATE INDEX "idx_invoice_status_due" ON "invoices" USING btree ("status", "dueDate");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "libraries" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "name" text NOT NULL,
    "slug" text NOT NULL,
    "email" text NOT NULL,
    "phone" text NOT NULL,
    "address" text NOT NULL,
    "city" text NOT NULL,
    "state" text NOT NULL,
    "pincode" text NOT NULL,
    "operatingHours" text,
    "settingsJson" text,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "deletedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "uq_library_slug" ON "libraries" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "manager_profiles" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "libraryId" uuid NOT NULL,
    "userId" uuid NOT NULL,
    "fullName" text NOT NULL,
    "email" text NOT NULL,
    "phone" text NOT NULL,
    "role" text NOT NULL,
    "isActive" boolean NOT NULL DEFAULT true,
    "lastLoginAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "deletedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "uq_manager_email" ON "manager_profiles" USING btree ("email");
CREATE UNIQUE INDEX "uq_manager_user_id" ON "manager_profiles" USING btree ("userId");
CREATE INDEX "idx_manager_library" ON "manager_profiles" USING btree ("libraryId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "notifications" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "libraryId" uuid NOT NULL,
    "studentId" uuid,
    "title" text NOT NULL,
    "message" text NOT NULL,
    "notificationType" text NOT NULL,
    "channel" text NOT NULL,
    "isRead" boolean NOT NULL DEFAULT false,
    "sentAt" timestamp without time zone,
    "readAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "idx_notification_student" ON "notifications" USING btree ("studentId", "isRead");
CREATE INDEX "idx_notification_library" ON "notifications" USING btree ("libraryId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "payments" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "invoiceId" uuid NOT NULL,
    "receiptNumber" text NOT NULL,
    "amount" double precision NOT NULL,
    "paymentMethod" text NOT NULL,
    "transactionReferenceId" text,
    "razorpayOrderId" text,
    "razorpayPaymentId" text,
    "razorpaySignature" text,
    "status" text NOT NULL,
    "paymentDate" timestamp without time zone NOT NULL,
    "notes" text,
    "collectedByManagerId" uuid,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "uq_receipt_number" ON "payments" USING btree ("receiptNumber");
CREATE INDEX "idx_payment_invoice" ON "payments" USING btree ("invoiceId");
CREATE INDEX "idx_payment_razorpay_order" ON "payments" USING btree ("razorpayOrderId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "seat_assignments" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "seatId" uuid NOT NULL,
    "studentMembershipId" uuid NOT NULL,
    "assignedFrom" timestamp without time zone NOT NULL,
    "assignedUntil" timestamp without time zone,
    "shiftTiming" text NOT NULL,
    "status" text NOT NULL,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "idx_assignment_seat_status" ON "seat_assignments" USING btree ("seatId", "status", "shiftTiming");
CREATE INDEX "idx_assignment_membership" ON "seat_assignments" USING btree ("studentMembershipId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "seat_reservations" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "seatId" uuid NOT NULL,
    "studentId" uuid NOT NULL,
    "reservedFrom" timestamp without time zone NOT NULL,
    "reservedUntil" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "reservationTokenFee" double precision NOT NULL DEFAULT 0.0,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "idx_reservation_seat" ON "seat_reservations" USING btree ("seatId", "status");
CREATE INDEX "idx_reservation_student" ON "seat_reservations" USING btree ("studentId");
CREATE INDEX "idx_reservation_expires" ON "seat_reservations" USING btree ("expiresAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "seats" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "sectionId" uuid NOT NULL,
    "seatNumber" text NOT NULL,
    "rowIndex" bigint NOT NULL,
    "colIndex" bigint NOT NULL,
    "seatType" text NOT NULL,
    "status" text NOT NULL,
    "hasPowerSocket" boolean NOT NULL DEFAULT true,
    "hasLocker" boolean NOT NULL DEFAULT false,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "uq_section_seat_number" ON "seats" USING btree ("sectionId", "seatNumber");
CREATE INDEX "idx_seat_status" ON "seats" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "sections" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "floorId" uuid NOT NULL,
    "name" text NOT NULL,
    "sectionType" text NOT NULL,
    "gridRows" bigint NOT NULL,
    "gridColumns" bigint NOT NULL,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "idx_section_floor" ON "sections" USING btree ("floorId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "student_memberships" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "studentId" uuid NOT NULL,
    "feePlanId" uuid NOT NULL,
    "startDate" timestamp without time zone NOT NULL,
    "endDate" timestamp without time zone NOT NULL,
    "nextBillingDate" timestamp without time zone NOT NULL,
    "agreedAmount" double precision NOT NULL,
    "discountAmount" double precision NOT NULL DEFAULT 0.0,
    "discountReason" text,
    "status" text NOT NULL,
    "autoRenew" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "idx_membership_student" ON "student_memberships" USING btree ("studentId");
CREATE INDEX "idx_membership_status" ON "student_memberships" USING btree ("status");
CREATE INDEX "idx_membership_next_billing" ON "student_memberships" USING btree ("nextBillingDate");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "students" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "libraryId" uuid NOT NULL,
    "fullName" text NOT NULL,
    "email" text NOT NULL,
    "phone" text NOT NULL,
    "alternatePhone" text,
    "idProofType" text NOT NULL,
    "idProofNumber" text NOT NULL,
    "idProofDocumentUrl" text,
    "avatarUrl" text,
    "permanentAddress" text,
    "emergencyContactName" text,
    "emergencyContactPhone" text,
    "status" text NOT NULL,
    "registeredAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "deletedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "uq_student_email_library" ON "students" USING btree ("libraryId", "email");
CREATE UNIQUE INDEX "uq_student_phone_library" ON "students" USING btree ("libraryId", "phone");
CREATE INDEX "idx_student_status" ON "students" USING btree ("status");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "audit_logs"
    ADD CONSTRAINT "audit_logs_fk_0"
    FOREIGN KEY("libraryId")
    REFERENCES "libraries"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "fee_plans"
    ADD CONSTRAINT "fee_plans_fk_0"
    FOREIGN KEY("libraryId")
    REFERENCES "libraries"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "floors"
    ADD CONSTRAINT "floors_fk_0"
    FOREIGN KEY("libraryId")
    REFERENCES "libraries"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "invoices"
    ADD CONSTRAINT "invoices_fk_0"
    FOREIGN KEY("studentMembershipId")
    REFERENCES "student_memberships"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "manager_profiles"
    ADD CONSTRAINT "manager_profiles_fk_0"
    FOREIGN KEY("libraryId")
    REFERENCES "libraries"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "notifications"
    ADD CONSTRAINT "notifications_fk_0"
    FOREIGN KEY("libraryId")
    REFERENCES "libraries"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "notifications"
    ADD CONSTRAINT "notifications_fk_1"
    FOREIGN KEY("studentId")
    REFERENCES "students"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "payments"
    ADD CONSTRAINT "payments_fk_0"
    FOREIGN KEY("invoiceId")
    REFERENCES "invoices"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "seat_assignments"
    ADD CONSTRAINT "seat_assignments_fk_0"
    FOREIGN KEY("seatId")
    REFERENCES "seats"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "seat_assignments"
    ADD CONSTRAINT "seat_assignments_fk_1"
    FOREIGN KEY("studentMembershipId")
    REFERENCES "student_memberships"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "seat_reservations"
    ADD CONSTRAINT "seat_reservations_fk_0"
    FOREIGN KEY("seatId")
    REFERENCES "seats"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "seat_reservations"
    ADD CONSTRAINT "seat_reservations_fk_1"
    FOREIGN KEY("studentId")
    REFERENCES "students"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "seats"
    ADD CONSTRAINT "seats_fk_0"
    FOREIGN KEY("sectionId")
    REFERENCES "sections"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "sections"
    ADD CONSTRAINT "sections_fk_0"
    FOREIGN KEY("floorId")
    REFERENCES "floors"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "student_memberships"
    ADD CONSTRAINT "student_memberships_fk_0"
    FOREIGN KEY("studentId")
    REFERENCES "students"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "student_memberships"
    ADD CONSTRAINT "student_memberships_fk_1"
    FOREIGN KEY("feePlanId")
    REFERENCES "fee_plans"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "students"
    ADD CONSTRAINT "students_fk_0"
    FOREIGN KEY("libraryId")
    REFERENCES "libraries"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR library_manager
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('library_manager', '20261124055149919-add-library-schema', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261124055149919-add-library-schema', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260129180959368', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129180959368', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260213194423028', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260213194423028', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260129181112269', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129181112269', "timestamp" = now();


--
-- ADVANCED DOMAIN INVARIANTS & CONSTRAINTS
--
-- 1. Prevent concurrent active seat assignments for same shift (No Double-Booking)
CREATE UNIQUE INDEX IF NOT EXISTS "uq_active_seat_assignment" 
    ON "seat_assignments" ("seatId", "shiftTiming") 
    WHERE "status" = 'active';

-- 2. Prevent duplicate invoicing for identical billing period
CREATE UNIQUE INDEX IF NOT EXISTS "uq_membership_billing_period" 
    ON "invoices" ("studentMembershipId", "billingPeriodStart", "billingPeriodEnd") 
    WHERE "status" != 'cancelled';

-- 3. Financial accounting check constraints
ALTER TABLE "invoices" 
    ADD CONSTRAINT "chk_invoice_non_negative_balance" 
    CHECK ("balanceAmount" >= 0 AND "paidAmount" >= 0);

ALTER TABLE "payments" 
    ADD CONSTRAINT "chk_payment_positive_amount" 
    CHECK ("amount" > 0);

COMMIT;
