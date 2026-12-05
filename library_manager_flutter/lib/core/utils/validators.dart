/// Reusable form validation rules aligned with backend AuthValidator rules.
class FormValidators {
  const FormValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp _slugRegex = RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$');
  static final RegExp _phoneDigitsRegex = RegExp(r'^[0-9]{10,15}$');
  static final RegExp _pincodeRegex = RegExp(r'^[0-9]{4,10}$');

  static String? requiredField(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required.';
    }
    return null;
  }

  static String? email(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Email address is required.';
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  static String? password(String? value, {bool enforceComplexity = true}) {
    final raw = value ?? '';
    if (raw.isEmpty) return 'Password is required.';
    if (!enforceComplexity) return null;
    if (raw.length < 8) {
      return 'Password must be at least 8 characters long.';
    }
    if (!RegExp(r'[A-Za-z]').hasMatch(raw) || !RegExp(r'[0-9]').hasMatch(raw)) {
      return 'Password must include both letters and numbers.';
    }
    return null;
  }

  static String? phone(String? value) {
    final normalized = (value ?? '').replaceAll(RegExp(r'[\s+\-()]'), '');
    if (normalized.isEmpty) return 'Phone number is required.';
    if (!_phoneDigitsRegex.hasMatch(normalized)) {
      return 'Enter a valid 10–15 digit phone number.';
    }
    return null;
  }

  static String? librarySlug(String? value) {
    final trimmed = value?.trim().toLowerCase() ?? '';
    if (trimmed.isEmpty) return 'Library slug is required.';
    if (trimmed.length < 3 || !_slugRegex.hasMatch(trimmed)) {
      return 'Use lowercase letters, numbers, and hyphens only (e.g. central-city).';
    }
    return null;
  }

  static String? pincode(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Pincode / ZIP code is required.';
    if (!_pincodeRegex.hasMatch(trimmed)) {
      return 'Enter a valid numeric pincode.';
    }
    return null;
  }

  /// Generates a clean URL-safe slug from a library display name.
  static String suggestSlug(String libraryName) {
    return libraryName
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
  }
}
