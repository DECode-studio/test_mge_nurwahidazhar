import 'package:flutter/foundation.dart';

class LoginViewModel extends ChangeNotifier {
  String _username = '';
  String _password = '';
  String? _errorMessage;
  bool _isSubmitting = false;

  String get username => _username;
  String get password => _password;
  String? get errorMessage => _errorMessage;
  bool get isSubmitting => _isSubmitting;

  void updateUsername(String value) {
    _username = value.trim();
    if (_errorMessage != null) {
      _setError(null);
    }
  }

  void updatePassword(String value) {
    _password = value.trim();
    if (_errorMessage != null) {
      _setError(null);
    }
  }

  Future<bool> submit() async {
    if (_isSubmitting) {
      return false;
    }

    _setSubmitting(true);

    final normalizedUsername = _username.toLowerCase();
    final sanitizedPassword = _password;

    if (normalizedUsername != 'mge') {
      _setError('Username atau password tidak sesuai.');
      _setSubmitting(false);
      return false;
    }

    if (!_isPasswordFormatValid(sanitizedPassword)) {
      _setError('Password harus 6-8 digit angka dan habis dibagi 3.');
      _setSubmitting(false);
      return false;
    }

    final parsedPassword = int.tryParse(sanitizedPassword);
    if (parsedPassword == null || parsedPassword % 3 != 0) {
      _setError('Password harus 6-8 digit angka dan habis dibagi 3.');
      _setSubmitting(false);
      return false;
    }

    _setError(null);
    _setSubmitting(false);
    return true;
  }

  bool _isPasswordFormatValid(String password) {
    final passwordRegex = RegExp(r'^\d{6,8}$');
    return passwordRegex.hasMatch(password);
  }

  void _setSubmitting(bool value) {
    _isSubmitting = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }
}
