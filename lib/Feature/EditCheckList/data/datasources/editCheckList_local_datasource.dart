import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/response_editCheckList.dart';

/// Local data source for EditCheckList using Hive
class EditCheckListLocalDataSource {
  static const String _editCheckListBoxName = 'EditCheckList_box';
  static const String _editCheckListCacheKey = 'EditCheckList_cache';
  static const String _lastUpdateKey = 'last_update';

  late Box _editCheckListBox;

  /// Initialize Hive box
  Future<void> init() async {
    _editCheckListBox = await Hive.openBox(_editCheckListBoxName);
  }

  /// Cache EditCheckList response
  Future<void> cacheEditCheckListResponse(
    EditCheckListResponse response) async {
    try {
      final jsonData = response.toJson();
      await _editCheckListBox.put(_editCheckListCacheKey, jsonData);
      await _editCheckListBox.put(_lastUpdateKey, DateTime.now().toIso8601String());
    } catch (e) {
      debugPrint('⚠️ Error caching EditCheckList response: $e');
      rethrow;
    }
  }

  /// Get cached EditCheckList response
  EditCheckListResponse? getCachedEditCheckListResponse() {
    final json = _editCheckListBox.get(_editCheckListCacheKey);
    if (json != null && json is Map) {
      try {
        return EditCheckListResponse.fromJson(Map<String, dynamic>.from(json));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Get last update time
  DateTime? getLastUpdateTime() {
    final dateString = _editCheckListBox.get(_lastUpdateKey);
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

  /// Clear all EditCheckList cache
  Future<void> clearCache() async {
    await _editCheckListBox.clear();
  }

  /// Check if there's cached data
  bool hasCache() {
    return _editCheckListBox.containsKey(_editCheckListCacheKey);
  }
}
