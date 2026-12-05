import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:library_manager_client/library_manager_client.dart';

/// Typed failure hierarchy used across repositories, state notifiers, and UI.
class AppFailure extends Equatable implements Exception {
  final String message;
  final int? statusCode;

  const AppFailure(this.message, {this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];

  @override
  String toString() => message;

  /// Converts raw exceptions from Serverpod, network, or local storage into
  /// clean, user-friendly [AppFailure] instances.
  factory AppFailure.fromError(Object error) {
    if (error is AppFailure) return error;

    if (error is ServerpodClientException) {
      return AppFailure(
        _extractServerpodMessage(error),
        statusCode: error.statusCode,
      );
    }

    if (error is SocketException) {
      return const AppFailure(
        'Cannot connect to the library server. Check your internet or server URL.',
      );
    }

    if (error is TimeoutException) {
      return const AppFailure(
        'The server took too long to respond. Please try again.',
      );
    }

    final raw = error.toString();
    if (raw.contains('SocketException') ||
        raw.contains('Connection refused') ||
        raw.contains('ClientException')) {
      return const AppFailure(
        'Unable to reach the server. Please make sure the backend is running.',
      );
    }

    return AppFailure(
      raw.replaceFirst('Exception: ', '').trim().isEmpty
          ? 'An unexpected error occurred.'
          : raw.replaceFirst('Exception: ', '').trim(),
    );
  }

  static String _extractServerpodMessage(ServerpodClientException error) {
    final trimmed = error.message.trim();
    if (trimmed.isEmpty) {
      return _fallbackForStatus(error.statusCode);
    }

    // Serverpod sometimes wraps JSON error payloads as `{ "message": "..." }`.
    if (trimmed.startsWith('{') && trimmed.endsWith('}')) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is Map<String, dynamic> && decoded['message'] is String) {
          final msg = (decoded['message'] as String).trim();
          if (msg.isNotEmpty) return msg;
        }
      } catch (_) {
        // Fall through to plain-string cleanup.
      }
    }

    // Strip server-side exception class prefixes if present.
    final cleaned = trimmed
        .replaceFirst(RegExp(r'^[A-Za-z]+Exception:\s*'), '')
        .trim();

    if (cleaned.isEmpty || cleaned == 'Internal server error') {
      return _fallbackForStatus(error.statusCode);
    }
    return cleaned;
  }

  static String _fallbackForStatus(int statusCode) {
    return switch (statusCode) {
      400 || 422 => 'Please check the entered details and try again.',
      401 => 'Invalid credentials or your session has expired.',
      403 => 'You do not have permission to perform this action.',
      404 => 'Requested resource was not found.',
      409 => 'A record with these details already exists.',
      -1 => 'Cannot reach the server. Please check your connection.',
      _ => 'Server error ($statusCode). Please try again.',
    };
  }
}
