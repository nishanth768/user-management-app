class Validators {
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter your name';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter your email address';
    }
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter your phone number';
    }
    final phoneRegex = RegExp(r'^\+?[0-9\s\-()]+$');
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');
    if (!phoneRegex.hasMatch(value.trim()) || digitsOnly.length != 10) {
      return 'Enter a valid phone number';
    }
    return null;
  }
}
