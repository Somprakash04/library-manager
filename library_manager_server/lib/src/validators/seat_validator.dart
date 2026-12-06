import '../exceptions/app_exceptions.dart';
import '../generated/protocol.dart';

/// Pure validation rules for Floors, Sections, Seats, and Seat Assignments.
class SeatValidator {
  const SeatValidator._();

  static void validateCreateFloor(CreateFloorRequest request) {
    final errors = <String, String>{};
    if (request.name.trim().length < 2) {
      errors['name'] = 'Floor name must be at least 2 characters.';
    }
    if (request.floorNumber < -5 || request.floorNumber > 100) {
      errors['floorNumber'] = 'Floor number must be between -5 and 100.';
    }
    if (errors.isNotEmpty) {
      throw ValidationException('Invalid floor details.', fieldErrors: errors);
    }
  }

  static void validateCreateSection(CreateSectionRequest request) {
    final errors = <String, String>{};
    if (request.name.trim().length < 2) {
      errors['name'] = 'Section name must be at least 2 characters.';
    }
    if (request.sectionType.trim().isEmpty) {
      errors['sectionType'] = 'Section type is required.';
    }
    if (request.gridRows < 1 || request.gridRows > 50) {
      errors['gridRows'] = 'Grid rows must be between 1 and 50.';
    }
    if (request.gridColumns < 1 || request.gridColumns > 50) {
      errors['gridColumns'] = 'Grid columns must be between 1 and 50.';
    }
    if (errors.isNotEmpty) {
      throw ValidationException(
        'Invalid section details.',
        fieldErrors: errors,
      );
    }
  }

  static void validateCreateSeat(CreateSeatRequest request) {
    final errors = <String, String>{};
    if (request.seatNumber.trim().isEmpty) {
      errors['seatNumber'] = 'Seat number is required.';
    } else if (request.seatNumber.trim().length > 20) {
      errors['seatNumber'] = 'Seat number cannot exceed 20 characters.';
    }
    if (request.rowIndex < 0) {
      errors['rowIndex'] = 'Row index cannot be negative.';
    }
    if (request.colIndex < 0) {
      errors['colIndex'] = 'Column index cannot be negative.';
    }
    if (errors.isNotEmpty) {
      throw ValidationException('Invalid seat details.', fieldErrors: errors);
    }
  }

  static void validateBulkCreateSeats(BulkCreateSeatsRequest request) {
    final errors = <String, String>{};
    final prefix = request.prefix.trim();
    if (prefix.isEmpty || prefix.length > 8) {
      errors['prefix'] = 'Seat prefix must be between 1 and 8 characters.';
    }
    if (request.rows < 1 || request.rows > 30) {
      errors['rows'] = 'Rows must be between 1 and 30.';
    }
    if (request.columns < 1 || request.columns > 30) {
      errors['columns'] = 'Columns must be between 1 and 30.';
    }
    if (request.rows * request.columns > 250) {
      errors['batchSize'] = 'Cannot generate more than 250 seats in one batch.';
    }
    if (request.startNumber < 1) {
      errors['startNumber'] = 'Start number must be at least 1.';
    }
    if (errors.isNotEmpty) {
      throw ValidationException(
        'Invalid bulk seat configuration.',
        fieldErrors: errors,
      );
    }
  }

  static void validateUpdateSeat(UpdateSeatRequest request) {
    final errors = <String, String>{};
    if (request.seatNumber != null && request.seatNumber!.trim().isEmpty) {
      errors['seatNumber'] = 'Seat number cannot be blank.';
    }
    if (request.rowIndex != null && request.rowIndex! < 0) {
      errors['rowIndex'] = 'Row index cannot be negative.';
    }
    if (request.colIndex != null && request.colIndex! < 0) {
      errors['colIndex'] = 'Column index cannot be negative.';
    }
    if (request.status == SeatStatus.occupied ||
        request.status == SeatStatus.reserved) {
      errors['status'] =
          'Use Assign, Release, or Reserve endpoints to mark a seat occupied or reserved.';
    }
    if (errors.isNotEmpty) {
      throw ValidationException('Invalid seat update.', fieldErrors: errors);
    }
  }

  /// Checks whether [requestedShift] conflicts with any shift in [activeShifts].
  /// Full Day conflicts with every shift; partial shifts conflict with Full Day
  /// or an identical partial shift.
  static bool hasShiftConflict({
    required ShiftTiming requestedShift,
    required Iterable<ShiftTiming> activeShifts,
  }) {
    if (activeShifts.isEmpty) return false;
    if (requestedShift == ShiftTiming.fullDay) return true;
    return activeShifts.any(
      (s) => s == ShiftTiming.fullDay || s == requestedShift,
    );
  }
}
