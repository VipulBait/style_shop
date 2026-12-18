abstract class BaseModel {
  const BaseModel();

  Map<String, dynamic> toJson();
}

class SafeParser {
  SafeParser._();

  static String parseString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    if (value is num || value is bool) return value.toString();
    return '';
  }

  static int parseInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value.trim()) ?? 0;
    return 0;
  }

  static double parseDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.trim()) ?? 0;
    return 0;
  }

  static bool parseBool(dynamic value) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      switch (value.trim().toLowerCase()) {
        case 'true':
        case '1':
        case 'yes':
          return true;
        default:
          return false;
      }
    }
    return false;
  }

  static List<T> parseList<T>(dynamic value) {
    if (value is! List) return <T>[];
    return value.whereType<T>().toList(growable: false);
  }

  static Map<String, dynamic> parseMap(dynamic value) {
    if (value is! Map) return <String, dynamic>{};
    return value.map((key, value) => MapEntry(key.toString(), value));
  }
}
