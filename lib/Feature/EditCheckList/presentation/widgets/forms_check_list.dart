import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:runnerapp/core/Helpers/network_helper.dart';

import '../../../../core/Localization/extension_locale.dart';
import '../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../core/Thems/Theme/theme_extensions.dart';
import '../../../../core/Thems/Typography/styles.dart';
import '../../../../core/Widget/button_customer.dart';
import '../../data/models/response_editCheckList.dart';
import '../../data/models/visit_types_response.dart';
import '../../domain/models/additional_visit_entry.dart';
import '../../domain/models/visit_form_state.dart';
import '../../domain/services/visit_service.dart';
import '../../domain/validators/visit_validator.dart';
import '../cubit/editCheckList_cubit.dart';
import 'sections/additional_visits_section.dart';
import 'sections/amount_collection_section.dart';
import 'sections/visit_info_section.dart';
import 'sections/visit_summary_section.dart';

class FormsCheclist extends StatefulWidget {
  final EditCheckListResponse response;
  final List<VisitTypeItem> visitTypes;

  const FormsCheclist({
    super.key,
    required this.response,
    required this.visitTypes,
  });

  @override
  State<FormsCheclist> createState() => _FormsCheclistState();
}

class _FormsCheclistState extends State<FormsCheclist> {
  late final VisitFormState _formState;

  @override
  void initState() {
    super.initState();

    // Initialize form state
    _formState = VisitFormState();

    // Add listeners to calculate total amount automatically
    _formState.amountCollectedController.addListener(_calculateTotalAmount);

    // Debug: Print all available fields from Form.io
    debugPrint('=== Form.io Record Fields ===');
    for (final field in widget.response.parsedRecordJson) {
      debugPrint('Field: ${field.name} = ${field.value}');
    }
    debugPrint('=== End Form.io Fields ===');

    // Initialize Visit Type from Form.io
    _formState.selectedVisitType = VisitService.initializeVisitType(
      widget.response,
      widget.visitTypes,
    );

    // Check if visit already started
    final visitState = VisitService.checkVisitStartedState(widget.response);
    _formState.isVisitStarted = visitState['isStarted'] as bool;
    _formState.visitStatus = visitState['status'] as String;
    _formState.visitStartTime = visitState['startTime'] as String?;
  }

  @override
  void dispose() {
    _formState.dispose();
    super.dispose();
  }

  /// Calculate total amount from main amount collected + all additional collector amounts
  void _calculateTotalAmount() {
    final total = VisitService.calculateTotalAmount(_formState);
    _formState.totalAmountController.text = total.toStringAsFixed(2);
  }

  /// Add a new additional visit entry
  void _addAdditionalVisit() {
    if (!_formState.isVisitStarted) {
      _showErrorSnackBar('❌ Please start the visit first');
      return;
    }

    setState(() {
      final entry = AdditionalVisitEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
      );

      // Add listener to calculate total when this entry's amount changes
      entry.collectorController.addListener(_calculateTotalAmount);

      _formState.additionalVisits.add(entry);
      debugPrint(
        '➕ Added additional visit #${_formState.additionalVisits.length}',
      );
    });
  }

  /// Delete an additional visit entry by ID
  void _deleteAdditionalVisit(String id) {
    setState(() {
      final index = _formState.additionalVisits.indexWhere((e) => e.id == id);
      if (index != -1) {
        _formState.additionalVisits[index].dispose();
        _formState.additionalVisits.removeAt(index);
        debugPrint(
          '🗑️ Deleted additional visit, remaining: ${_formState.additionalVisits.length}',
        );

        // Recalculate total after deletion
        _calculateTotalAmount();
      }
    });
  }

  Future<void> _handleStartVisit() async {
    debugPrint('🟢 START VISIT BUTTON PRESSED!');

    // Show immediate feedback
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🔄 Processing Start Visit...'),
          backgroundColor: Colors.blue,
          duration: Duration(seconds: 2),
        ),
      );
    }

    // Validate start visit
    final validation = await VisitValidator.validateStartVisit(
      context: context,
      response: widget.response,
    );

    if (!validation.isSuccess) {
      if (mounted) {
        _showErrorSnackBar('❌ ${validation.message}');

        if (validation.details != null) {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Validation Error'),
              content: Text(validation.details!),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        }
      }
      return;
    }

    // All validations passed - Start visit
    debugPrint('🎉 ALL VALIDATIONS PASSED! Starting visit...');
    final now = DateTime.now();
    final distance = validation.data!['distance'] as double;

    if (mounted) {
      setState(() {
        _formState.isVisitStarted = true;
        _formState.visitStatus = 'In Progress';
        _formState.visitStartTime = DateFormat('HH:mm:ss').format(now);
        _formState.visitStartDateTime = now;
      });

      debugPrint('✅ Visit started successfully!');
      _showSuccessSnackBar('✅ ${context.tr('visit_started_successfully')}');

      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('✅ Visit Started'),
          content: Text(
            'Visit started successfully!\n\n'
            'Start Time: ${_formState.visitStartTime}\n'
            'Status: In Progress\n'
            'Distance: ${distance.toStringAsFixed(0)}m\n\n'
            'You can now fill the form fields.',
            style: TextStyles.bodyRegularMedium.copyWith(
              color: context.extraColors.text,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _handleEndVisit() async {
    debugPrint('🔴 END VISIT BUTTON CLICKED');

    // Validate before ending
    final validation = VisitValidator.validateBeforeEndVisit(
      isVisitStarted: _formState.isVisitStarted,
      isVisitEnded: _formState.isVisitEnded,
      visitStartDateTime: _formState.visitStartDateTime,
    );

    if (!validation.isSuccess) {
      if (mounted) {
        _showErrorSnackBar('❌ ${validation.message}');
      }
      return;
    }

    debugPrint('🎉 Ending visit...');
    final now = DateTime.now();
    final durationStr = VisitService.calculateDuration(
      _formState.visitStartDateTime!,
      now,
    );

    if (mounted) {
      setState(() {
        _formState.isVisitEnded = true;
        _formState.visitStatus = 'Completed';
        _formState.visitEndTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(now);
        _formState.visitDuration = durationStr;
      });

      debugPrint('✅ Visit ended successfully!');
      _showSuccessSnackBar('✅ Visit ended successfully!');

      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('✅ Visit Ended'),
          content: Text(
            'Visit ended successfully!\n\n'
            'End Time: ${_formState.visitEndTime}\n'
            'Duration: $durationStr\n'
            'Status: Completed\n\n'
            'You can now submit the form.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  bool _validateBeforeSave() {
    final validation = VisitValidator.validateBeforeSave(
      context: context,
      isVisitStarted: _formState.isVisitStarted,
      visitStatus: _formState.visitStatus,
      visitStartTime: _formState.visitStartTime,
    );

    if (!validation.isSuccess) {
      _showErrorSnackBar(validation.message!);
      return false;
    }

    return true;
  }

  /// Build Record JSON from all form data
  String _buildRecordJson() {
    return VisitService.buildRecordJson(_formState, widget.response);
  }

  void _handleSave() async {
    if (!_validateBeforeSave()) {
      return;
    }

    // Check network connectivity before saving
    final hasInternet = await NetworkHelper.checkAndShowNoInternetSnackbar(
      context,
    );
    if (!hasInternet) {
      return;
    }

    debugPrint('💾 SAVE button clicked');

    final recordJson = _buildRecordJson();

    // Collect all attachments from additional visits
    final List<File> allAdditionalVisitAttachments = [];
    for (var entry in _formState.additionalVisits) {
      allAdditionalVisitAttachments.addAll(entry.attachments);
    }

    debugPrint(
      '📎 Sending ${_formState.generalAttachments.length} general attachments',
    );
    debugPrint(
      '📎 Sending ${allAdditionalVisitAttachments.length} additional visit attachments',
    );

    // Use the new method with file uploads
    context.read<EditCheckListCubit>().saveFormRecordWithFiles(
      formId: widget.response.formId,
      recordId: widget.response.recordId,
      recordJson: recordJson,
      isSubmitted: false, // Save as draft
      generalAttachments: _formState.generalAttachments.isNotEmpty
          ? _formState.generalAttachments
          : null,
      additionalVisitAttachments: allAdditionalVisitAttachments.isNotEmpty
          ? allAdditionalVisitAttachments
          : null,
    );
  }

  void _handleSubmit() async {
    if (!_validateBeforeSave()) {
      return;
    }

    // Check network connectivity
    final hasInternet = await NetworkHelper.checkAndShowNoInternetSnackbar(
      context,
    );
    if (!hasInternet) {
      return;
    }

    debugPrint('✅ SUBMIT button clicked');

    // Additional validations for submit
    if (!_formState.isVisitStarted) {
      _showErrorSnackBar('❌ Please start the visit first');
      return;
    }

    if (_formState.visitStatus == null || _formState.visitStatus!.isEmpty) {
      _showErrorSnackBar('❌ Visit status is missing');
      return;
    }

    if (_formState.visitStartTime == null ||
        _formState.visitStartTime!.isEmpty) {
      _showErrorSnackBar('❌ Visit start time is missing');
      return;
    }

    final recordJson = _buildRecordJson();

    // Collect all attachments from additional visits
    final List<File> allAdditionalVisitAttachments = [];
    for (var entry in _formState.additionalVisits) {
      allAdditionalVisitAttachments.addAll(entry.attachments);
    }

    debugPrint(
      '📎 Submitting ${_formState.generalAttachments.length} general attachments',
    );
    debugPrint(
      '📎 Submitting ${allAdditionalVisitAttachments.length} additional visit attachments',
    );

    // Use the new method with file uploads
    context.read<EditCheckListCubit>().saveFormRecordWithFiles(
      formId: widget.response.formId,
      recordId: widget.response.recordId,
      recordJson: recordJson,
      isSubmitted: true, // Submit as final
      generalAttachments: _formState.generalAttachments.isNotEmpty
          ? _formState.generalAttachments
          : null,
      additionalVisitAttachments: allAdditionalVisitAttachments.isNotEmpty
          ? allAdditionalVisitAttachments
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('🔵 Building FormsChecklist Widget');
    debugPrint('🔵 - isVisitStarted: ${_formState.isVisitStarted}');
    debugPrint('🔵 - Visit Types count: ${widget.visitTypes.length}');

    return SingleChildScrollView(
      child: Padding(
        padding: 16.allPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Start Visit Button
            ButtonCustomer(
              onPressed: _formState.isVisitStarted
                  ? null
                  : () {
                      debugPrint('🔴 START VISIT BUTTON CLICKED');
                      _handleStartVisit();
                    },
              text: context.tr("start_visit"),
              backgroundColor: _formState.isVisitStarted
                  ? context.extraColors.borderColor
                  : context.extraColors.success,
            ),
            20.vh,

            // Visit Information Section
            VisitInfoSection(
              response: widget.response,
              visitTypes: widget.visitTypes,
              visitStatus: _formState.visitStatus,
              visitStartTime: _formState.visitStartTime,
              selectedVisitType: _formState.selectedVisitType,
              onVisitTypeChanged: (value) {
                setState(() {
                  _formState.selectedVisitType = value;
                });
              },
            ),
            12.vh,

            // Amount Collection Section
            AmountCollectionSection(
              amountCollectedController: _formState.amountCollectedController,
              additionalNotesController: _formState.additionalNotesController,
              isVisitStarted: _formState.isVisitStarted,
            ),
            24.vh,

            // Additional Visits Section
            AdditionalVisitsSection(
              additionalVisits: _formState.additionalVisits,
              visitTypes: widget.visitTypes,
              isVisitStarted: _formState.isVisitStarted,
              onAddVisit: _addAdditionalVisit,
              onDeleteVisit: _deleteAdditionalVisit,
              onVisitTypeChanged: (entry, value) {
                setState(() {
                  entry.visitType = value;
                });
              },
              onAttachmentsChanged: (entry, files) {
                setState(() {
                  entry.attachments = List<File>.from(files);
                });
              },
            ),
            24.vh,

            // Visit Summary Section
            VisitSummarySection(
              totalAmountController: _formState.totalAmountController,
              visitEndTime: _formState.visitEndTime,
              visitDuration: _formState.visitDuration,
              response: widget.response,
              generalAttachments: _formState.generalAttachments,
              onAttachmentsChanged: (files) {
                setState(() {
                  _formState.generalAttachments = List<File>.from(files);
                });
              },
            ),
            24.vh,

            // Action Buttons
            ButtonCustomer(
              onPressed: (_formState.isVisitStarted && !_formState.isVisitEnded)
                  ? _handleEndVisit
                  : null,
              text: _formState.isVisitEnded ? "Visit Ended ✓" : "End Visit",
              backgroundColor: _formState.isVisitEnded
                  ? context.extraColors.borderColor
                  : (_formState.isVisitStarted
                        ? Colors.orange
                        : context.extraColors.borderColor),
            ),
            12.vh,

            ButtonCustomer(
              onPressed: _formState.isVisitStarted ? _handleSave : null,
              text: context.tr("save"),
              backgroundColor: _formState.isVisitStarted
                  ? context.colors.primary
                  : context.extraColors.borderColor,
            ),
            12.vh,

            ButtonCustomer(
              onPressed: _formState.isVisitStarted ? _handleSubmit : null,
              text: context.tr("submit"),
              backgroundColor: _formState.isVisitStarted
                  ? context.extraColors.success
                  : context.extraColors.borderColor,
            ),
            24.vh,
          ],
        ),
      ),
    );
  }
}
