import 'package:unorm_dart/unorm_dart.dart' as unorm;

class InputSanitizer {
  InputSanitizer._();

  static String sanitize(String input, {int maxLength = 500}) {
    if (input.isEmpty) return input;
    String result = input;
    result = unorm.nfkc(result);
    result = result.trim();
    result = _stripControlChars(result);
    if (result.length > maxLength) {
      result = result.substring(0, maxLength);
    }
    return result;
  }

  static String? sanitizeOptional(String? input, {int maxLength = 500}) {
    if (input == null) return null;
    final cleaned = sanitize(input, maxLength: maxLength);
    return cleaned.isEmpty ? null : cleaned;
  }

  static String _stripControlChars(String input) {
    final buf = StringBuffer();
    for (int i = 0; i < input.length; i++) {
      final code = input.codeUnitAt(i);
      if (code < 0x20 && code != 0x09 && code != 0x0A && code != 0x0D) continue;
      if (code >= 0x7F && code <= 0x9F) continue;
      buf.writeCharCode(code);
    }
    return buf.toString();
  }
}
