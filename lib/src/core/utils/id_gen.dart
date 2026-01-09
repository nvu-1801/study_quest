import 'dart:math';

/// Simple ID generator
class IdGen {
  static final _random = Random();

  /// Generate a unique ID
  static String generate() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomPart = _random.nextInt(999999).toString().padLeft(6, '0');
    return '$timestamp$randomPart';
  }
}
