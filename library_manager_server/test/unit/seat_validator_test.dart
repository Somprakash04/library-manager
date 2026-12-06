import 'package:library_manager_server/src/exceptions/app_exceptions.dart';
import 'package:library_manager_server/src/generated/protocol.dart';
import 'package:library_manager_server/src/validators/seat_validator.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

void main() {
  group('SeatValidator Unit Tests', () {
    test('rejects invalid bulk seat batch larger than 250 seats', () {
      expect(
        () => SeatValidator.validateBulkCreateSeats(
          BulkCreateSeatsRequest(
            sectionId: UuidValue.fromString(
              '11111111-1111-1111-1111-111111111111',
            ),
            prefix: 'A',
            rows: 20,
            columns: 15,
            startNumber: 1,
            seatType: SeatType.standard,
            hasPowerSocket: true,
            hasLocker: false,
          ),
        ),
        throwsA(isA<ValidationException>()),
      );
    });

    test('rejects manual status override to occupied or reserved', () {
      expect(
        () => SeatValidator.validateUpdateSeat(
          UpdateSeatRequest(
            seatId: UuidValue.fromString(
              '11111111-1111-1111-1111-111111111111',
            ),
            status: SeatStatus.occupied,
          ),
        ),
        throwsA(isA<ValidationException>()),
      );
    });

    test('enforces shift conflict rules accurately', () {
      // Full Day conflicts with any partial shift.
      expect(
        SeatValidator.hasShiftConflict(
          requestedShift: ShiftTiming.fullDay,
          activeShifts: [ShiftTiming.morning],
        ),
        isTrue,
      );
      expect(
        SeatValidator.hasShiftConflict(
          requestedShift: ShiftTiming.evening,
          activeShifts: [ShiftTiming.fullDay],
        ),
        isTrue,
      );

      // Morning + Evening on same physical seat do NOT conflict.
      expect(
        SeatValidator.hasShiftConflict(
          requestedShift: ShiftTiming.evening,
          activeShifts: [ShiftTiming.morning],
        ),
        isFalse,
      );

      // Duplicate Morning conflicts.
      expect(
        SeatValidator.hasShiftConflict(
          requestedShift: ShiftTiming.morning,
          activeShifts: [ShiftTiming.morning],
        ),
        isTrue,
      );
    });
  });
}
