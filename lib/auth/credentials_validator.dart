/// SW-8: validation rules for email/password sign-up and sign-in.
class CredentialsValidator {
  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  /// Returns an error message or null when the email is valid.
  static String? validateEmail(String value) {
    final email = value.trim();
    if (email.isEmpty) return 'Введіть email';
    if (!_email.hasMatch(email)) return 'Некоректний email';
    return null;
  }

  /// Password must contain at least 8 characters.
  static String? validatePassword(String value) {
    if (value.length < 8) return 'Пароль має містити щонайменше 8 символів';
    return null;
  }
}
