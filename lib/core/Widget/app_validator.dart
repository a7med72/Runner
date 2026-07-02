class AppValidator {
  /// Required field
  static String? requiredField(
    String? value, {
    String fieldName = 'This field',
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  //login
   static String? emailUsernameOrNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email, username, or employee number is required';
    }

    final text = value.trim();

    // Email
    final emailRegex = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$');

    // Username: letters, numbers, underscore, dot, hyphen
    final usernameRegex = RegExp(r'^[a-zA-Z][a-zA-Z0-9._-]{2,29}$');

    // Employee number: digits only
    final numberRegex = RegExp(r'^\d+$');

    if (emailRegex.hasMatch(text) ||
        usernameRegex.hasMatch(text) ||
        numberRegex.hasMatch(text)) {
      return null;
    }

    return 'Enter a valid email, username, or employee number';
  }

  /// Email
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email';
    }

    return null;
  }

  /// Password
  static String? password(String? value, {int minLength = 8}) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < minLength) {
      return 'Password must be at least $minLength characters';
    }

    return null;
  }

  /// Confirm Password
  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }

    if (value != password) {
      return 'Passwords do not match';
    }

    return null;
  }

  /// Phone
  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }

    final phoneRegex = RegExp(r'^[0-9]{10,15}$');

    if (!phoneRegex.hasMatch(value.trim())) {
      return 'Enter a valid phone number';
    }

    return null;
  }

  /// Username
  static String? username(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Username is required';
    }

    if (value.length < 3) {
      return 'Username must be at least 3 characters';
    }

    return null;
  }

  /// Name
  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }

    if (value.trim().length < 2) {
      return 'Enter a valid name';
    }

    return null;
  }

  /// Number
  static String? number(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Number is required';
    }

    if (double.tryParse(value) == null) {
      return 'Enter a valid number';
    }

    return null;
  }

  /// Integer
  static String? integer(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Number is required';
    }

    if (int.tryParse(value) == null) {
      return 'Enter a valid integer';
    }

    return null;
  }

  /// URL
  static String? url(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'URL is required';
    }

    final uri = Uri.tryParse(value);

    if (uri == null || !uri.hasAbsolutePath) {
      return 'Enter a valid URL';
    }

    return null;
  }

  /// Minimum length
  static String? minLength(String? value, {required int length}) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }

    if (value.length < length) {
      return 'Minimum $length characters';
    }

    return null;
  }

  /// Maximum length
  static String? maxLength(String? value, {required int length}) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }

    if (value.length > length) {
      return 'Maximum $length characters';
    }

    return null;
  }

  /// Range length
  static String? rangeLength(
    String? value, {
    required int min,
    required int max,
  }) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }

    if (value.length < min || value.length > max) {
      return 'Must be between $min and $max characters';
    }

    return null;
  }
}
