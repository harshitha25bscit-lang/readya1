abstract final class Validators {
  static String? requiredField(String? value, {String label = 'This field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  static String? email(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Email is required';
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!regex.hasMatch(trimmed)) return 'Enter a valid email address';
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.length < 8) return 'Password must be at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(text)) {
      return 'Include at least 1 uppercase letter';
    }
    if (!RegExp(r'[0-9]').hasMatch(text)) {
      return 'Include at least 1 number';
    }
    return null;
  }

  static String? phone(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Phone number is required';
    if (!RegExp(r'^[0-9+\-\s]{7,15}$').hasMatch(trimmed)) {
      return 'Enter a valid phone number';
    }
    return null;
  }
}

Future<({T? data, String? error})> safeExecute<T>(
  Future<T> Function() action, {
  String fallbackMessage = 'Something went wrong. Please try again.',
}) async {
  try {
    final result = await action();
    return (data: result, error: null);
  } catch (e) {
    return (data: null, error: fallbackMessage);
  }
}
