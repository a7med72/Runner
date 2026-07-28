import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/response_notification.dart';

/// Local data source for Categories using Hive
class NotificationLocalDataSource {
  static const String _notificationBoxName = 'notification_box';
  static const String _notificationCacheKey = 'notification_cache';
  static const String _lastUpdateKey = 'last_update';

  late Box _notificationBox;

  /// Initialize Hive box
  Future<void> init() async {
    _notificationBox = await Hive.openBox(_notificationBoxName);
  }

  /// Cache notification response
  Future<void> cachenotificationResponse(NotificationResponse response) async {
    try {
      final jsonData = response.toJson();
      await _notificationBox.put(_notificationCacheKey, jsonData);
      await _notificationBox.put(_lastUpdateKey, DateTime.now().toIso8601String());
    } catch (e) {
      debugPrint('⚠️ Error caching notification response: $e');
      rethrow;
    }
  }

  /// Get cached notification response
  NotificationResponse? getCachednotificationResponse() {
    final json = _notificationBox.get(_notificationCacheKey);
    if (json != null && json is Map) {
      try {
        return NotificationResponse.fromJson(Map<String, dynamic>.from(json));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Get last update time
  DateTime? getLastUpdateTime() {
    final dateString = _notificationBox.get(_lastUpdateKey);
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

  /// Clear all notification cache
  Future<void> clearCache() async {
    await _notificationBox.clear();
  }

  /// Check if there's cached data
  bool hasCache() {
    return _notificationBox.containsKey(_notificationCacheKey);
  }
}
