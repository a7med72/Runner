import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:runnerapp/Feature/Home/data/models/response_category.dart';

/// Local data source for Categories using Hive
class CategoryLocalDataSource {
  static const String _categoryBoxName = 'category_box';
  static const String _categoryCacheKey = 'category_cache';
  static const String _lastUpdateKey = 'last_update';

  late Box _categoryBox;

  /// Initialize Hive box
  Future<void> init() async {
    _categoryBox = await Hive.openBox(_categoryBoxName);
  }

  /// Cache category response
  Future<void> cacheCategoryResponse(CategoryResponse response) async {
    try {
      final jsonData = response.toJson();
      await _categoryBox.put(_categoryCacheKey, jsonData);
      await _categoryBox.put(_lastUpdateKey, DateTime.now().toIso8601String());
    } catch (e) {
      debugPrint('⚠️ Error caching category response: $e');
      rethrow;
    }
  }

  /// Get cached category response
  CategoryResponse? getCachedCategoryResponse() {
    final json = _categoryBox.get(_categoryCacheKey);
    if (json != null && json is Map) {
      try {
        return CategoryResponse.fromJson(Map<String, dynamic>.from(json));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Get last update time
  DateTime? getLastUpdateTime() {
    final dateString = _categoryBox.get(_lastUpdateKey);
    if (dateString != null && dateString is String) {
      try {
        return DateTime.parse(dateString);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Check if cache is expired (older than 1 hour)
  bool isCacheExpired() {
    final lastUpdate = getLastUpdateTime();
    if (lastUpdate == null) return true;

    final now = DateTime.now();
    final difference = now.difference(lastUpdate);

    // Cache expires after 1 hour
    return difference.inHours >= 1;
  }

  /// Clear all category cache
  Future<void> clearCache() async {
    await _categoryBox.clear();
  }

  /// Check if there's cached data
  bool hasCache() {
    return _categoryBox.containsKey(_categoryCacheKey);
  }
}
