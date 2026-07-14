/// Helper methods for form validation.
class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'required_field';
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!regex.hasMatch(value)) return 'invalid_email';
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'required_field';
    if (value.length < 6) return 'invalid_password_length';
    return null;
  }

  static String? validateNotEmpty(String? value) {
    if (value == null || value.isEmpty) return 'required_field';
    return null;
  }

  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) return 'required_field';
    // basic regex for illustration
    final regex = RegExp(r'^\+?[0-9]{7,15}$');
    if (!regex.hasMatch(value)) return 'invalid_phone';
    return null;
  }
}
