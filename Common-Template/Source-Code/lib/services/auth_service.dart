import 'dart:convert';
import 'dart:math';

class AuthUser {
  const AuthUser({
    required this.name,
    required this.email,
  });

  final String name;
  final String email;
}

class AuthResult {
  const AuthResult({required this.success, required this.message});

  final bool success;
  final String message;
}

class _StoredAccount {
  _StoredAccount({
    required this.name,
    required this.email,
    required this.salt,
    required this.passwordHash,
  });

  final String name;
  final String email;
  String salt;
  String passwordHash;
}

/// Manages user registration, sign-in, sign-out, and password recovery.
class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final Map<String, _StoredAccount> _accounts = {};
  AuthUser? _currentUser;

  AuthUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  static String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Email is required';
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!regex.hasMatch(email)) return 'Enter a valid email address';
    return null;
  }

  static String? validatePassword(String? value) {
    final password = value ?? '';
    if (password.length < 8) return 'Password must be at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Include at least 1 uppercase letter';
    }
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return 'Include at least 1 number';
    }
    return null;
  }

  String _generateSalt() {
    final rng = Random.secure();
    final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
    return base64UrlEncode(bytes);
  }

  String _hashPassword(String password, String salt) {
    final bytes = utf8.encode('$salt:$password');
    var h1 = 0x811c9dc5;
    var h2 = 0x01000193;
    for (final b in bytes) {
      h1 ^= b;
      h1 = (h1 * 0x01000193) & 0xFFFFFFFF;
      h2 = ((h2 << 5) + h2 + b) & 0xFFFFFFFF;
    }
    return '${h1.toRadixString(16).padLeft(8, '0')}${h2.toRadixString(16).padLeft(8, '0')}';
  }

  AuthResult register({
    required String name,
    required String email,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    if (_accounts.containsKey(normalizedEmail)) {
      return const AuthResult(
        success: false,
        message: 'An account with this email already exists.',
      );
    }
    final salt = _generateSalt();
    final hash = _hashPassword(password, salt);
    final account = _StoredAccount(
      name: name.trim(),
      email: normalizedEmail,
      salt: salt,
      passwordHash: hash,
    );
    _accounts[normalizedEmail] = account;
    _currentUser = AuthUser(name: account.name, email: account.email);
    return const AuthResult(
      success: true,
      message: 'Account created successfully.',
    );
  }

  AuthResult login({
    required String email,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    final account = _accounts[normalizedEmail];
    if (account == null) {
      return const AuthResult(
        success: false,
        message: 'Invalid email or password.',
      );
    }
    final hash = _hashPassword(password, account.salt);
    if (hash != account.passwordHash) {
      return const AuthResult(
        success: false,
        message: 'Invalid email or password.',
      );
    }
    _currentUser = AuthUser(name: account.name, email: account.email);
    return const AuthResult(success: true, message: 'Welcome back!');
  }

  AuthResult resetPassword({
    required String email,
    required String newPassword,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    final account = _accounts[normalizedEmail];
    if (account == null) {
      return const AuthResult(
        success: false,
        message: 'No account found for that email.',
      );
    }
    final salt = _generateSalt();
    account.salt = salt;
    account.passwordHash = _hashPassword(newPassword, salt);
    return const AuthResult(
      success: true,
      message: 'Password updated. You can now sign in.',
    );
  }

  void logout() {
    _currentUser = null;
  }
}
