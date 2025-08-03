import 'dart:convert';

/// Utility class for JSON operations
class JsonUtils {
  /// Safely parse JSON string to Map
  static Map<String, dynamic>? parseJsonObject(String? jsonString) {
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = json.decode(jsonString);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Safely parse JSON string to List
  static List<dynamic>? parseJsonArray(String? jsonString) {
    if (jsonString == null || jsonString.isEmpty) return null;

    try {
      final decoded = json.decode(jsonString);
      if (decoded is List<dynamic>) {
        return decoded;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Safely encode object to JSON string
  static String? encodeToJson(dynamic object) {
    try {
      return json.encode(object);
    } catch (e) {
      return null;
    }
  }

  /// Get value from nested JSON with null safety
  static T? getNestedValue<T>(Map<String, dynamic>? json, String path) {
    if (json == null) return null;

    final keys = path.split('.');
    dynamic current = json;

    for (final key in keys) {
      if (current is Map<String, dynamic> && current.containsKey(key)) {
        current = current[key];
      } else {
        return null;
      }
    }

    return current is T ? current : null;
  }
}
