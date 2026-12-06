import 'package:library_manager_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given FloorEndpoint & SeatEndpoint',
    (sessionBuilder, endpoints) {
      Future<
        ({
          TestSessionBuilder authSession,
          Library library,
          StudentMembership membershipA,
          StudentMembership membershipB,
        })
      >
      seedManagerAndStudents(TestSessionBuilder baseBuilder) async {
        final session = baseBuilder.build();
        try {
          final now = DateTime.now().toUtc();
          final suffix = now.microsecondsSinceEpoch;
          final userId = const Uuid().v4obj();

          final library = await Library.db.insertRow(
            session,
            Library(
              name: 'Seat Test Library $suffix',
              slug: 'seat-test-$suffix',
              email: 'seat_lib_$suffix@library.com',
              phone: '9000012345',
              address: '10 Study Lane',
              city: 'Bengaluru',
              state: 'Karnataka',
              pincode: '560001',
              isActive: true,
              createdAt: now,
              updatedAt: now,
            ),
          );

          await ManagerProfile.db.insertRow(
            session,
            ManagerProfile(
              libraryId: library.id,
              userId: userId,
              fullName: 'Seat Manager',
              email: 'seat_mgr_$suffix@library.com',
              phone: '9000012346',
              role: ManagerRole.libraryManager,
              isActive: true,
              createdAt: now,
              updatedAt: now,
            ),
          );

          final plan = await FeePlan.db.insertRow(
            session,
            FeePlan(
              libraryId: library.id,
              name: 'Monthly Plan',
              durationUnit: FeeDurationUnit.month,
              durationValue: 1,
              baseAmount: 1500,
              shiftTiming: ShiftTiming.fullDay,
              createdAt: now,
              updatedAt: now,
            ),
          );

          final studentA = await Student.db.insertRow(
            session,
            Student(
              libraryId: library.id,
              fullName: 'Riya Verma',
              email: 'riya_$suffix@student.com',
              phone: '9880000001',
              idProofType: IdProofType.aadhaar,
              idProofNumber: 'AADHAAR-1-$suffix',
              status: StudentStatus.active,
              registeredAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

          final studentB = await Student.db.insertRow(
            session,
            Student(
              libraryId: library.id,
              fullName: 'Kabir Mehta',
              email: 'kabir_$suffix@student.com',
              phone: '9880000002',
              idProofType: IdProofType.aadhaar,
              idProofNumber: 'AADHAAR-2-$suffix',
              status: StudentStatus.active,
              registeredAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );

          final membershipA = await StudentMembership.db.insertRow(
            session,
            StudentMembership(
              studentId: studentA.id,
              feePlanId: plan.id,
              startDate: now,
              endDate: now.add(const Duration(days: 30)),
              nextBillingDate: now.add(const Duration(days: 30)),
              agreedAmount: 1500,
              status: MembershipStatus.active,
              createdAt: now,
              updatedAt: now,
            ),
          );

          final membershipB = await StudentMembership.db.insertRow(
            session,
            StudentMembership(
              studentId: studentB.id,
              feePlanId: plan.id,
              startDate: now,
              endDate: now.add(const Duration(days: 30)),
              nextBillingDate: now.add(const Duration(days: 30)),
              agreedAmount: 1500,
              status: MembershipStatus.active,
              createdAt: now,
              updatedAt: now,
            ),
          );

          final authSession = baseBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              userId.toString(),
              {Scope('manager')},
            ),
          );

          return (
            authSession: authSession,
            library: library,
            membershipA: membershipA,
            membershipB: membershipB,
          );
        } finally {
          await session.close();
        }
      }

      test(
        'creates floor, section, bulk seats, and computes floor layout KPIs',
        () async {
          final ctx = await seedManagerAndStudents(sessionBuilder);

          final floor = await endpoints.floor.createFloor(
            ctx.authSession,
            CreateFloorRequest(
              name: 'Ground Floor',
              floorNumber: 0,
              description: 'Silent Reading Hall',
            ),
          );

          final section = await endpoints.floor.createSection(
            ctx.authSession,
            CreateSectionRequest(
              floorId: floor.id,
              name: 'Zone A',
              sectionType: 'AC Silent',
              gridRows: 2,
              gridColumns: 3,
            ),
          );

          final createdSeats = await endpoints.seat.bulkCreateSeats(
            ctx.authSession,
            BulkCreateSeatsRequest(
              sectionId: section.id,
              prefix: 'A',
              rows: 2,
              columns: 3,
              startNumber: 1,
              seatType: SeatType.standard,
              hasPowerSocket: true,
              hasLocker: false,
            ),
          );

          expect(createdSeats.length, equals(6));
          expect(createdSeats.first.seatNumber, equals('A-01'));
          expect(createdSeats.last.seatNumber, equals('A-06'));

          final layout = await endpoints.seat.getFloorLayout(ctx.authSession);
          expect(layout.floors.length, equals(1));
          expect(layout.sections.length, equals(1));
          expect(layout.totalCount, equals(6));
          expect(layout.vacantCount, equals(6));
          expect(layout.occupiedCount, equals(0));
        },
      );

      test(
        'enforces shift compatibility on assignSeat and restores vacant status on release',
        () async {
          final ctx = await seedManagerAndStudents(sessionBuilder);

          final floor = await endpoints.floor.createFloor(
            ctx.authSession,
            CreateFloorRequest(name: 'First Floor', floorNumber: 1),
          );
          final section = await endpoints.floor.createSection(
            ctx.authSession,
            CreateSectionRequest(
              floorId: floor.id,
              name: 'Cubicles',
              sectionType: 'Private',
              gridRows: 1,
              gridColumns: 2,
            ),
          );
          final seatDetail = await endpoints.seat.createSeat(
            ctx.authSession,
            CreateSeatRequest(
              sectionId: section.id,
              seatNumber: 'C-01',
              rowIndex: 0,
              colIndex: 0,
              seatType: SeatType.privateCubicle,
              hasPowerSocket: true,
              hasLocker: true,
            ),
          );

          // 1. Assign Morning shift to Student A -> occupied.
          final afterMorning = await endpoints.seat.assignSeat(
            ctx.authSession,
            AssignSeatRequest(
              seatId: seatDetail.seat.id,
              studentMembershipId: ctx.membershipA.id,
              shiftTiming: ShiftTiming.morning,
            ),
          );
          expect(afterMorning.seat.status, equals(SeatStatus.occupied));
          expect(afterMorning.activeAssignments.length, equals(1));
          expect(
            afterMorning.activeAssignments.first.studentName,
            equals('Riya Verma'),
          );

          // 2. Assigning Full Day on same seat must fail (conflict with Morning).
          await expectLater(
            () => endpoints.seat.assignSeat(
              ctx.authSession,
              AssignSeatRequest(
                seatId: seatDetail.seat.id,
                studentMembershipId: ctx.membershipB.id,
                shiftTiming: ShiftTiming.fullDay,
              ),
            ),
            throwsException,
          );

          // 3. Assigning Evening shift to Student B on same seat succeeds!
          final afterEvening = await endpoints.seat.assignSeat(
            ctx.authSession,
            AssignSeatRequest(
              seatId: seatDetail.seat.id,
              studentMembershipId: ctx.membershipB.id,
              shiftTiming: ShiftTiming.evening,
            ),
          );
          expect(afterEvening.activeAssignments.length, equals(2));

          // 4. Release only Morning shift -> seat remains occupied (Evening still active).
          final afterMorningRelease = await endpoints.seat.releaseSeat(
            ctx.authSession,
            ReleaseSeatRequest(
              seatId: seatDetail.seat.id,
              shiftTiming: ShiftTiming.morning,
            ),
          );
          expect(afterMorningRelease.seat.status, equals(SeatStatus.occupied));
          expect(afterMorningRelease.activeAssignments.length, equals(1));
          expect(
            afterMorningRelease.activeAssignments.first.assignment.shiftTiming,
            equals(ShiftTiming.evening),
          );

          // 5. Release Evening shift -> seat becomes vacant.
          final afterAllReleased = await endpoints.seat.releaseSeat(
            ctx.authSession,
            ReleaseSeatRequest(seatId: seatDetail.seat.id),
          );
          expect(afterAllReleased.seat.status, equals(SeatStatus.vacant));
          expect(afterAllReleased.activeAssignments, isEmpty);
        },
      );

      test(
        'prevents putting an occupied seat into maintenance or deleting it',
        () async {
          final ctx = await seedManagerAndStudents(sessionBuilder);

          final floor = await endpoints.floor.createFloor(
            ctx.authSession,
            CreateFloorRequest(name: 'Second Floor', floorNumber: 2),
          );
          final section = await endpoints.floor.createSection(
            ctx.authSession,
            CreateSectionRequest(
              floorId: floor.id,
              name: 'Quiet Zone',
              sectionType: 'Standard',
              gridRows: 1,
              gridColumns: 1,
            ),
          );
          final created = await endpoints.seat.createSeat(
            ctx.authSession,
            CreateSeatRequest(
              sectionId: section.id,
              seatNumber: 'Q-01',
              rowIndex: 0,
              colIndex: 0,
              seatType: SeatType.standard,
            ),
          );

          await endpoints.seat.assignSeat(
            ctx.authSession,
            AssignSeatRequest(
              seatId: created.seat.id,
              studentMembershipId: ctx.membershipA.id,
              shiftTiming: ShiftTiming.fullDay,
            ),
          );

          // Putting occupied seat into maintenance fails.
          await expectLater(
            () => endpoints.seat.updateSeat(
              ctx.authSession,
              UpdateSeatRequest(
                seatId: created.seat.id,
                status: SeatStatus.maintenance,
              ),
            ),
            throwsException,
          );

          // Deleting occupied seat fails.
          await expectLater(
            () => endpoints.seat.deleteSeat(ctx.authSession, created.seat.id),
            throwsException,
          );
        },
      );
    },
    rollbackDatabase: RollbackDatabase.afterEach,
  );
}
