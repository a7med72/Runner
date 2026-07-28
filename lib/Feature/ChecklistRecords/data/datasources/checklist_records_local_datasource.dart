import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/models/response_checklist_records.dart';

class ChecklistRecordsLocalDataSource {
  static const String _boxName = 'checklist_records_box';
  static const String _cacheKey = 'checklist_records_cache';
  static const String _lastUpdateKey = 'last_update';

  late Box _box;

  Future<void> init() async {
    _box = await Hive.openBox(_boxName);
  }

  Future<void> cacheResponse(ChecklistRecordsResponse response) async {
    try {
      await _box.put(_cacheKey, response.toJson());
      await _box.put(_lastUpdateKey, DateTime.now().toIso8601String());
    } catch (e) {
      debugPrint('⚠️ Error caching checklist records: $e');
      rethrow;
    }
  }

  ChecklistRecordsResponse? getCachedResponse() {
    final json = _box.get(_cacheKey);
    if (json != null && json is Map) {
      try {
        return ChecklistRecordsResponse.fromJson(Map<String, dynamic>.from(json));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  DateTime? getLastUpdateTime() {
    final dateString = _box.get(_lastUpdateKey);
    if (dateString != null && dateString is String) {
      try {
        return DateTime.parse(dateString);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  Future<void> clearCache() async => _box.clear();

  bool hasCache() => _box.containsKey(_cacheKey);
}
