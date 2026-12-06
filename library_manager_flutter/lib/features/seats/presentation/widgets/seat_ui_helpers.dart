import 'package:flutter/material.dart';
import 'package:library_manager_client/library_manager_client.dart';

/// Shared UI formatting helpers for Seat statuses, types, and shifts.
class SeatUiHelpers {
  const SeatUiHelpers._();

  static String statusLabel(SeatStatus status) => switch (status) {
    SeatStatus.vacant => 'Vacant',
    SeatStatus.occupied => 'Occupied',
    SeatStatus.reserved => 'Reserved',
    SeatStatus.maintenance => 'Unavailable',
  };

  static String seatTypeLabel(SeatType type) => switch (type) {
    SeatType.standard => 'Standard',
    SeatType.premiumErgonomic => 'Ergonomic',
    SeatType.recliner => 'Recliner',
    SeatType.privateCubicle => 'Cubicle',
  };

  static IconData seatTypeIcon(SeatType type) => switch (type) {
    SeatType.standard => Icons.chair_alt_rounded,
    SeatType.premiumErgonomic => Icons.chair_rounded,
    SeatType.recliner => Icons.weekend_rounded,
    SeatType.privateCubicle => Icons.desk_rounded,
  };

  static String shiftLabel(ShiftTiming shift) => switch (shift) {
    ShiftTiming.fullDay => 'Full Day',
    ShiftTiming.morning => 'Morning',
    ShiftTiming.evening => 'Evening',
    ShiftTiming.night => 'Night',
  };

  static ({Color background, Color border, Color foreground}) statusPalette(
    SeatStatus status,
    ColorScheme scheme,
  ) {
    final isDark = scheme.brightness == Brightness.dark;
    return switch (status) {
      SeatStatus.vacant => (
        background: isDark ? const Color(0xFF0E332C) : const Color(0xFFE6F7F2),
        border: const Color(0xFF00897B),
        foreground: isDark ? const Color(0xFF80CBC4) : const Color(0xFF00695C),
      ),
      SeatStatus.occupied => (
        background: isDark ? const Color(0xFF1F2859) : const Color(0xFFE8ECFF),
        border: const Color(0xFF3949AB),
        foreground: isDark ? const Color(0xFFC5CAE9) : const Color(0xFF283593),
      ),
      SeatStatus.reserved => (
        background: isDark ? const Color(0xFF3B2C0A) : const Color(0xFFFFF4DC),
        border: const Color(0xFFE69500),
        foreground: isDark ? const Color(0xFFFFD54F) : const Color(0xFF9C6000),
      ),
      SeatStatus.maintenance => (
        background: scheme.surfaceContainerHighest,
        border: scheme.outline,
        foreground: scheme.onSurfaceVariant,
      ),
    };
  }
}
