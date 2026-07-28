import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:runnerapp/Feature/Collection/data/models/response_forms.dart';

/// Local data source for Collection using Hive
class CollectionLocalDataSource {
  static const String _collectionBoxName = 'collection_box';
  static const String _collectionCacheKey = 'collection_cache';
  static const String _lastUpdateKey = 'last_update';

  late Box _collectionBox;

  /// Initialize Hive box
  Future<void> init() async {
    _collectionBox = await Hive.openBox(_collectionBoxName);
  }

  /// Cache Collection response
  Future<void> cacheCollectionResponse(FormsResponse response) async {
    try {
      final jsonData = response.toJson();
      await _collectionBox.put(_collectionCacheKey, jsonData);
      await _collectionBox.put(_lastUpdateKey, DateTime.now().toIso8601String());
    } catch (e) {
      debugPrint('⚠️ Error caching collection response: $e');
      rethrow;
    }
  }

  /// Get cached Collection response
  FormsResponse? getCachedCollectionResponse() {
    final json = _collectionBox.get(_collectionCacheKey);
    if (json != null && json is Map) {
      try {
        return FormsResponse.fromJson(Map<String, dynamic>.from(json));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Get last update time
  DateTime? getLastUpdateTime() {
    final dateString = _collectionBox.get(_lastUpdateKey);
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

  /// Clear all Collection cache
  Future<void> clearCache() async {
    await _collectionBox.clear();
  }

  /// Check if there's cached data
  bool hasCache() {
    return _collectionBox.containsKey(_collectionCacheKey);
  }
}
