import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:runnerapp/Feature/Planner/data/models/response_planner.dart';

/// Local data source for Planner using Hive
class PlannerLocalDataSource {
  static const String _plannerBoxName = 'planner_box';
  static const String _plannerCacheKey = 'planner_cache';
  static const String _lastUpdateKey = 'last_update';

  late Box _plannerBox;

  /// Initialize Hive box
  Future<void> init() async {
    _plannerBox = await Hive.openBox(_plannerBoxName);
  }

  /// Cache planner response
  Future<void> cachePlannerResponse(PlannerResponse response) async {
    try {
      final jsonData = response.toJson();
      await _plannerBox.put(_plannerCacheKey, jsonData);
      await _plannerBox.put(_lastUpdateKey, DateTime.now().toIso8601String());
    } catch (e) {
      debugPrint('⚠️ Error caching planner response: $e');
      rethrow;
    }
  }

  /// Get cached planner response
  PlannerResponse? getCachedPlannerResponse() {
    final json = _plannerBox.get(_plannerCacheKey);
    if (json != null && json is Map) {
      try {
        return PlannerResponse.fromJson(Map<String, dynamic>.from(json));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Get last update time
  DateTime? getLastUpdateTime() {
    final dateString = _plannerBox.get(_lastUpdateKey);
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

  /// Clear all planner cache
  Future<void> clearCache() async {
    await _plannerBox.clear();
  }

  /// Check if there's cached data
  bool hasCache() {
    return _plannerBox.containsKey(_plannerCacheKey);
  }
}
