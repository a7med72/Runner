import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

/// Helper class for GPS and location operations
class LocationHelper {
  LocationHelper._();

  /// SET TO TRUE FOR TESTING ONLY - bypasses GPS validation
  /// MUST BE FALSE IN PRODUCTION!
  static const bool TESTING_MODE = true; // TODO: Change to false for production
  static const double TESTING_LATITUDE =
      27.1613399; // Customer location for testing
  static const double TESTING_LONGITUDE =
      31.185234; // Customer location for testing

  /// Request location permission
  static Future<bool> requestLocationPermission() async {
    final status = await Permission.location.request();
    return status.isGranted;
  }

  /// Check if location permission is granted
  static Future<bool> hasLocationPermission() async {
    final status = await Permission.location.status;
    return status.isGranted;
  }

  /// Get current device location with detailed error reporting
  /// Returns a map with 'position' and 'error' keys
  static Future<Map<String, dynamic>> getCurrentLocationWithDetails() async {
    // TESTING MODE: Return fake position at customer location
    if (TESTING_MODE) {
      debugPrint(
        '⚠️⚠️⚠️ TESTING MODE ACTIVE - Using fake GPS coordinates ⚠️⚠️⚠️',
      );
      debugPrint('   Test Location: $TESTING_LATITUDE, $TESTING_LONGITUDE');
      return {
        'position': Position(
          latitude: TESTING_LATITUDE,
          longitude: TESTING_LONGITUDE,
          timestamp: DateTime.now(),
          accuracy: 10.0,
          altitude: 0.0,
          altitudeAccuracy: 0.0,
          heading: 0.0,
          headingAccuracy: 0.0,
          speed: 0.0,
          speedAccuracy: 0.0,
        ),
        'error': null,
      };
    }

    try {
      // Check if location services are enabled
      debugPrint('🔍 Checking if location services are enabled...');
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        debugPrint('❌ Location services are disabled');
        return {
          'position': null,
          'error':
              'Location services are disabled. Please enable GPS in device settings.',
        };
      }
      debugPrint('✅ Location services are enabled');

      // Check permission
      debugPrint('🔍 Checking location permission...');
      LocationPermission permission = await Geolocator.checkPermission();
      debugPrint('   Current permission: $permission');

      if (permission == LocationPermission.denied) {
        debugPrint('⚠️ Permission denied, requesting...');
        permission = await Geolocator.requestPermission();
        debugPrint('   After request: $permission');

        if (permission == LocationPermission.denied) {
          debugPrint('❌ Permission denied by user');
          return {
            'position': null,
            'error':
                'Location permission denied. Please grant location permission in app settings.',
          };
        }
      }

      if (permission == LocationPermission.deniedForever) {
        debugPrint('❌ Permission denied forever');
        return {
          'position': null,
          'error':
              'Location permission permanently denied. Please enable it in device settings.',
        };
      }

      debugPrint('✅ Permission granted, getting position...');

      // Get current position with timeout
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 10),
      );

      debugPrint('✅ Got position: ${position.latitude}, ${position.longitude}');
      return {'position': position, 'error': null};
    } catch (e) {
      debugPrint('❌ Exception getting location: $e');
      return {'position': null, 'error': 'Error getting location: $e'};
    }
  }

  /// Get current device location (simple version for backwards compatibility)
  /// Returns null if permission denied or location unavailable
  static Future<Position?> getCurrentLocation() async {
    final result = await getCurrentLocationWithDetails();
    return result['position'];
  }

  /// Calculate distance between two coordinates using Haversine formula
  /// Returns distance in meters
  static double calculateDistance({
    required double lat1,
    required double lon1,
    required double lat2,
    required double lon2,
  }) {
    const double earthRadius = 6371000; // Earth radius in meters

    // Convert degrees to radians
    final dLat = _degreesToRadians(lat2 - lat1);
    final dLon = _degreesToRadians(lon2 - lon1);

    final a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  /// Convert degrees to radians
  static double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }

  /// Check if distance between two points is within maximum allowed
  static bool isWithinDistance({
    required double lat1,
    required double lon1,
    required double lat2,
    required double lon2,
    required double maxDistanceMeters,
  }) {
    final distance = calculateDistance(
      lat1: lat1,
      lon1: lon1,
      lat2: lat2,
      lon2: lon2,
    );
    return distance <= maxDistanceMeters;
  }
}
