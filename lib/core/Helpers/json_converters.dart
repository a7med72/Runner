import 'dart:convert';

String stringOrValueFromJson(Object? json) {
  if (json == null) {
    return '';
  }

  if (json is String) {
    return json.trim().isEmpty ? '' : json;
  }

  if (json is num || json is bool) {
    return json.toString();
  }

  return jsonEncode(json);
}

Object? stringOrValueToJson(String? object) => object;

List<T> decodeJsonList<T>(
  Object? json,
  T Function(Map<String, dynamic>) fromJsonValue,
) {
  if (json == null) {
    return [];
  }

  if (json is String) {
    final trimmed = json.trim();
    if (trimmed.isEmpty) {
      return [];
    }

    try {
      final decoded = jsonDecode(trimmed);
      return _decodeList(decoded, fromJsonValue);
    } catch (_) {
      return [];
    }
  }

  return _decodeList(json, fromJsonValue);
}

List<T> _decodeList<T>(
  Object? json,
  T Function(Map<String, dynamic>) fromJsonValue,
) {
  if (json is List) {
    return json
        .whereType<Map>()
        .map((item) => fromJsonValue(Map<String, dynamic>.from(item)))
        .toList();
  }

  if (json is Map) {
    return [fromJsonValue(Map<String, dynamic>.from(json))];
  }

  return [];
}
