import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/response_editCheckList.dart';
import '../../data/models/visit_types_response.dart';
import '../models/visit_form_state.dart';

class VisitService {
  /// Initialize visit type from Form.io data
  static VisitTypeItem? initializeVisitType(
    EditCheckListResponse response,
    List<VisitTypeItem> visitTypes,
  ) {
    final visitTypeField = response.parsedRecordJson.firstWhere(
      (field) => field.name == 'visitType',
      orElse: () => RecordField(name: '', value: null),
    );

    if (visitTypeField.value != null && visitTypeField.value is Map) {
      final visitTypeMap = visitTypeField.value as Map;
      final visitTypeName = visitTypeMap['name']?.toString();
      final visitTypeCode = visitTypeMap['code']?.toString();

      debugPrint(
        '🔍 Looking for visit type: name=$visitTypeName, code=$visitTypeCode',
      );

      if (visitTypeName != null || visitTypeCode != null) {
        for (final item in visitTypes) {
          if (item.name == visitTypeName ||
              item.code == visitTypeCode ||
              item.name == visitTypeCode ||
              item.code == visitTypeName) {
            debugPrint('✅ Found matching visit type: ${item.name}');
            return item;
          }
        }
      }
    }

    return null;
  }

  /// Check if visit is already started from Form.io data
  static Map<String, dynamic> checkVisitStartedState(
    EditCheckListResponse response,
  ) {
    final existingStatus = response.getRecordValue('visitStatus');
    final existingTime = response.getRecordValue('hdnVisitStartTime');

    debugPrint('⚙️ Checking visit started state:');
    debugPrint('   - existingStatus: $existingStatus');
    debugPrint('   - existingTime: $existingTime');

    bool isStarted = false;
    String status = existingStatus ?? 'Planned';
    String? startTime;

    if (existingTime != null && existingTime.isNotEmpty) {
      isStarted = true;
      status = existingStatus ?? 'In Progress';
      startTime = existingTime;
      debugPrint('✅ Visit already started (has start time)');
    } else if (existingStatus != null &&
        (existingStatus.toLowerCase().contains('progress') ||
            existingStatus.toLowerCase().contains('completed'))) {
      isStarted = true;
      status = existingStatus;
      debugPrint('✅ Visit already started (status is $existingStatus)');
    } else {
      debugPrint('⏸️ Visit NOT started yet (status: $status, no start time)');
    }

    return {'isStarted': isStarted, 'status': status, 'startTime': startTime};
  }

  /// Calculate total amount from all inputs
  static double calculateTotalAmount(VisitFormState state) {
    final mainAmount =
        double.tryParse(state.amountCollectedController.text) ?? 0.0;

    double additionalTotal = 0.0;
    for (var entry in state.additionalVisits) {
      final amount = double.tryParse(entry.collectorController.text) ?? 0.0;
      additionalTotal += amount;
    }

    final total = mainAmount + additionalTotal;
    debugPrint(
      '💰 Total: $mainAmount + $additionalTotal (${state.additionalVisits.length} entries) = $total',
    );

    return total;
  }

  /// Calculate visit duration
  static String calculateDuration(DateTime startTime, DateTime endTime) {
    final duration = endTime.difference(startTime);
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// Build record JSON from form state
  static String buildRecordJson(
    VisitFormState state,
    EditCheckListResponse response,
  ) {
    final Map<String, dynamic> recordData = {};

    // Visit Information
    if (state.visitStatus != null) {
      recordData['visitStatus'] = state.visitStatus;
    }
    if (state.visitStartTime != null) {
      recordData['visitStartTime'] = state.visitStartTime;
    }
    if (state.visitEndTime != null) {
      recordData['visitEndTime'] = state.visitEndTime;
    }
    if (state.visitDuration != null) {
      recordData['visitDuration'] = state.visitDuration;
    }

    // Main Visit Type
    if (state.selectedVisitType != null) {
      recordData['visitType'] = {
        'name': state.selectedVisitType!.name,
        'code': state.selectedVisitType!.code,
        'haveMoney': state.selectedVisitType!.haveMoney,
      };
    }

    // Amounts
    recordData['amountCollected'] = state.amountCollectedController.text;
    recordData['totalAmount'] = state.totalAmountController.text;

    // Additional Notes
    recordData['additionalNotes'] = state.additionalNotesController.text;

    // Additional Visits
    if (state.additionalVisits.isNotEmpty) {
      recordData['additionalVisits'] = state.additionalVisits
          .map((entry) => entry.toJson())
          .toList();
    }

    // General Attachments
    recordData['generalAttachments'] = state.generalAttachments
        .map((f) => f.path)
        .toList();

    // Include all original Form.io fields
    for (final field in response.parsedRecordJson) {
      if (!recordData.containsKey(field.name)) {
        recordData[field.name] = field.value;
      }
    }

    final jsonString = jsonEncode(recordData);
    debugPrint('📦 Built Record JSON (${jsonString.length} chars)');
    return jsonString;
  }

  /// Format date from Form.io value
  static String formatVisitDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) {
      return 'No Date';
    }

    try {
      final parsedDate = DateTime.parse(dateStr);
      return DateFormat('yyyy-MM-dd').format(parsedDate);
    } catch (e) {
      return dateStr;
    }
  }

  /// Get visit date from multiple possible field names
  static String? getVisitDate(EditCheckListResponse response) {
    return response.getRecordValue('visitDate') ??
        response.getRecordValue('visit_date') ??
        response.getRecordValue('date') ??
        response.getRecordValue('plannerDate') ??
        response.getRecordValue('plannedDate') ??
        response.getRecordValue('visitdate') ??
        response.getRecordValue('plannerdate');
  }

  /// Get customer name from multiple possible field names
  static String getCustomerName(EditCheckListResponse response) {
    return response.getRecordValue('customer') ??
        response.getRecordValue('hdnCustomerName') ??
        response.getRecordValue('customerName') ??
        '';
  }

  /// Get period from multiple possible field names
  static String getPeriod(EditCheckListResponse response) {
    return response.getRecordValue('period') ??
        response.getRecordValue('periodCode') ??
        response.getRecordValue('periodList') ??
        '';
  }

  /// Get customer balance from multiple possible field names
  static String getCustomerBalance(EditCheckListResponse response) {
    return response.getRecordValue('customerBalance') ??
        response.getRecordValue('indebtedness') ??
        response.getRecordValue('customerCredit') ??
        response.getRecordValue('periodBalance') ??
        '';
  }
}
