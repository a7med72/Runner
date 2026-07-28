import 'dart:io';
import 'package:flutter/material.dart';
import '../../data/models/visit_types_response.dart';
import 'additional_visit_entry.dart';

/// State class for visit form data
class VisitFormState {
  VisitTypeItem? selectedVisitType;
  bool isVisitStarted;
  bool isVisitEnded;
  String? visitStatus;
  String? visitStartTime;
  String? visitEndTime;
  DateTime? visitStartDateTime;
  String? visitDuration;
  List<File> generalAttachments;
  List<AdditionalVisitEntry> additionalVisits;

  // Controllers
  final TextEditingController additionalNotesController;
  final TextEditingController amountCollectedController;
  final TextEditingController totalAmountController;

  VisitFormState({
    this.selectedVisitType,
    this.isVisitStarted = false,
    this.isVisitEnded = false,
    this.visitStatus,
    this.visitStartTime,
    this.visitEndTime,
    this.visitStartDateTime,
    this.visitDuration,
    List<File>? generalAttachments,
    List<AdditionalVisitEntry>? additionalVisits,
    TextEditingController? additionalNotesController,
    TextEditingController? amountCollectedController,
    TextEditingController? totalAmountController,
  }) : generalAttachments = generalAttachments ?? [],
       additionalVisits = additionalVisits ?? [],
       additionalNotesController =
           additionalNotesController ?? TextEditingController(),
       amountCollectedController =
           amountCollectedController ?? TextEditingController(),
       totalAmountController = totalAmountController ?? TextEditingController();

  void dispose() {
    additionalNotesController.dispose();
    amountCollectedController.dispose();
    totalAmountController.dispose();
    for (var entry in additionalVisits) {
      entry.dispose();
    }
  }
}
