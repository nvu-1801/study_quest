/// Input validators
class Validators {
  /// Validate that a string is not empty
  static String? required(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'Field'} is required';
    }
    return null;
  }

  /// Validate minimum length
  static String? minLength(String? value, int length, {String? fieldName}) {
    if (value == null || value.length < length) {
      return '${fieldName ?? 'Field'} must be at least $length characters';
    }
    return null;
  }

  /// Validate that a number is positive
  static String? positiveNumber(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'Field'} is required';
    }
    final number = int.tryParse(value);
    if (number == null || number <= 0) {
      return '${fieldName ?? 'Field'} must be a positive number';
    }
    return null;
  }
}
