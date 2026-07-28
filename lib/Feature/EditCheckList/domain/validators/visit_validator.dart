import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/Helpers/location_helper.dart';
import '../../../../core/Localization/extension_locale.dart';
import '../../data/models/response_editCheckList.dart';

class VisitValidator {
  /// Validates GPS location and distance from customer
  static Future<ValidationResult> validateStartVisit({
    required BuildContext context,
    required EditCheckListResponse response,
  }) async {
    // STEP 1: Get current device GPS
    debugPrint('📍 Step 1: Requesting GPS location...');
    final position = await LocationHelper.getCurrentLocation();

    if (position == null) {
      return ValidationResult.failure(
        context.tr('error_gps_permission'),
        details:
            'Cannot get GPS location.\n\n'
            'Possible reasons:\n'
            '• Location permission not granted\n'
            '• GPS is turned off\n'
            '• Testing on emulator (use real device)\n\n'
            'Please check device settings.',
      );
    }

    debugPrint(
      '✅ GPS: Got position - lat: ${position.latitude}, lon: ${position.longitude}',
    );

    // STEP 2: Get customer location
    final customerLocationResult = _getCustomerLocation(response);
    if (!customerLocationResult.isSuccess) {
      return customerLocationResult;
    }

    final customerLat = customerLocationResult.data!['lat'] as double;
    final customerLon = customerLocationResult.data!['lon'] as double;

    // STEP 3: Calculate distance
    final distance = LocationHelper.calculateDistance(
      lat1: position.latitude,
      lon1: position.longitude,
      lat2: customerLat,
      lon2: customerLon,
    );

    debugPrint('   - Distance: ${distance.toStringAsFixed(2)} meters');

    if (distance > 300) {
      return ValidationResult.failure(
        '${context.tr('error_distance_too_far')} (${distance.toStringAsFixed(0)}m > 300m)',
        details:
            'You are too far from the customer location.\n\n'
            'Your location:\n'
            'Lat: ${position.latitude.toStringAsFixed(6)}\n'
            'Lon: ${position.longitude.toStringAsFixed(6)}\n\n'
            'Customer location:\n'
            'Lat: ${customerLat.toStringAsFixed(6)}\n'
            'Lon: ${customerLon.toStringAsFixed(6)}\n\n'
            'Distance: ${distance.toStringAsFixed(0)} meters\n'
            'Maximum: 300 meters',
        data: {'distance': distance, 'position': position},
      );
    }

    // STEP 4: Validate visit date
    final dateValidation = _validateVisitDate(context, response);
    if (!dateValidation.isSuccess) {
      return dateValidation;
    }

    return ValidationResult.success(
      data: {'distance': distance, 'position': position},
    );
  }

  /// Extract and validate customer location from Form.io data
  static ValidationResult _getCustomerLocation(EditCheckListResponse response) {
    final customerLocationStr = response.getRecordValue('customerLocation');

    if (customerLocationStr == null || customerLocationStr.isEmpty) {
      return ValidationResult.failure(
        'Customer location not found in Form.io data',
        details:
            'The customerLocation field is empty or not found.\n\n'
            'Available fields:\n${response.parsedRecordJson.map((f) => '• ${f.name}').join('\n')}',
      );
    }

    // Parse "lat,long" format
    final locationParts = customerLocationStr.split(',');
    if (locationParts.length != 2) {
      return ValidationResult.failure(
        'Invalid customer location format (expected: "lat,long")',
      );
    }

    final customerLat = double.tryParse(locationParts[0].trim());
    final customerLon = double.tryParse(locationParts[1].trim());

    if (customerLat == null || customerLon == null) {
      return ValidationResult.failure('Invalid customer location coordinates');
    }

    return ValidationResult.success(
      data: {'lat': customerLat, 'lon': customerLon},
    );
  }

  /// Validate that visit date matches today
  static ValidationResult _validateVisitDate(
    BuildContext context,
    EditCheckListResponse response,
  ) {
    final visitDateStr =
        response.getRecordValue('visitDate') ??
        response.getRecordValue('visit_date') ??
        response.getRecordValue('date') ??
        response.getRecordValue('plannerDate') ??
        response.getRecordValue('plannedDate');

    if (visitDateStr == null || visitDateStr.isEmpty) {
      debugPrint('⚠️ No visit date found - skipping date validation');
      return ValidationResult.success();
    }

    try {
      final visitDate = DateTime.parse(visitDateStr);
      final today = DateTime.now();
      final visitDateOnly = DateTime(
        visitDate.year,
        visitDate.month,
        visitDate.day,
      );
      final todayDateOnly = DateTime(today.year, today.month, today.day);

      if (!visitDateOnly.isAtSameMomentAs(todayDateOnly)) {
        return ValidationResult.failure(
          context.tr('error_visit_date_invalid'),
          details:
              'Visit must be performed on the scheduled date.\n\n'
              'Scheduled: ${DateFormat('yyyy-MM-dd').format(visitDateOnly)}\n'
              'Today: ${DateFormat('yyyy-MM-dd').format(todayDateOnly)}',
        );
      }

      return ValidationResult.success();
    } catch (e) {
      debugPrint('⚠️ Error parsing visit date: $e');
      return ValidationResult.success(); // Don't fail on parse error
    }
  }

  /// Validate before save
  static ValidationResult validateBeforeSave({
    required BuildContext context,
    required bool isVisitStarted,
    required String? visitStatus,
    required String? visitStartTime,
  }) {
    if (!isVisitStarted) {
      return ValidationResult.failure(context.tr('error_visit_not_started'));
    }

    if (visitStatus == null || visitStatus.isEmpty) {
      return ValidationResult.failure('Visit Status is required');
    }

    if (visitStartTime == null || visitStartTime.isEmpty) {
      return ValidationResult.failure('Visit Start Time is required');
    }

    return ValidationResult.success();
  }

  /// Validate before ending visit
  static ValidationResult validateBeforeEndVisit({
    required bool isVisitStarted,
    required bool isVisitEnded,
    required DateTime? visitStartDateTime,
  }) {
    if (!isVisitStarted) {
      return ValidationResult.failure(
        'Please start the visit first before ending it',
      );
    }

    if (isVisitEnded) {
      return ValidationResult.failure('Visit has already been ended');
    }

    if (visitStartDateTime == null) {
      return ValidationResult.failure('Visit start time is missing');
    }

    return ValidationResult.success();
  }
}

/// Validation result wrapper
class ValidationResult {
  final bool isSuccess;
  final String? message;
  final String? details;
  final Map<String, dynamic>? data;

  ValidationResult._({
    required this.isSuccess,
    this.message,
    this.details,
    this.data,
  });

  factory ValidationResult.success({Map<String, dynamic>? data}) {
    return ValidationResult._(isSuccess: true, data: data);
  }

  factory ValidationResult.failure(
    String message, {
    String? details,
    Map<String, dynamic>? data,
  }) {
    return ValidationResult._(
      isSuccess: false,
      message: message,
      details: details,
      data: data,
    );
  }
}
