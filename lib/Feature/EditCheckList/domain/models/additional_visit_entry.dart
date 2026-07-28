import 'dart:io';
import 'package:flutter/material.dart';
import '../../data/models/visit_types_response.dart';

/// Model class for additional visit entries
class AdditionalVisitEntry {
  final String id;
  VisitTypeItem? visitType;
  final TextEditingController collectorController;
  List<File> attachments;

  AdditionalVisitEntry({
    required this.id,
    this.visitType,
    TextEditingController? collectorController,
    List<File>? attachments,
  }) : collectorController = collectorController ?? TextEditingController(),
       attachments = attachments ?? [];

  void dispose() {
    collectorController.dispose();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'visitType': visitType != null
          ? {
              'name': visitType!.name,
              'code': visitType!.code,
              'haveMoney': visitType!.haveMoney,
            }
          : null,
      'collector': collectorController.text,
      'attachments': attachments.map((f) => f.path).toList(),
    };
  }
}
