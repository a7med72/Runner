import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/EditCheckList/presentation/cubit/editCheckList_state.dart';

import '../../../../core/Network/api_result.dart';
import '../../data/models/request_editCheckList.dart';
import '../../data/models/request_save_form_record.dart';
import '../../data/models/visit_types_response.dart';
import '../../domain/usecases/editCheckList_usecase.dart';

class EditCheckListCubit extends Cubit<EditCheckListState> {
  final EditCheckListUsecase _checkListUsecase;

  EditCheckListCubit(this._checkListUsecase)
    : super(const EditCheckListState.initial());

  bool _isLoading = false;

  Future<void> fetchEditCheckList({
    required int formId,
    required int recordId,
  }) async {
    if (_isLoading) return;
    _isLoading = true;

    if (!isClosed) {
      emit(const EditCheckListState.loading());
    }

    final editResult = await _checkListUsecase.call(
      RequestEditCheckList(formId: formId, recordId: recordId),
    );
    final visitTypesResult = await _checkListUsecase.getVisitTypes();

    // Check if cubit is still open before processing results
    if (isClosed) {
      _isLoading = false;
      return;
    }

    final visitTypes = visitTypesResult.map(
      success: (success) => success.data.data ?? <VisitTypeItem>[],
      failure: (_) => <VisitTypeItem>[],
    );

    editResult.map(
      success: (success) {
        if (!isClosed) {
          emit(EditCheckListState.getEditCheckList(success.data, visitTypes));
        }
      },
      failure: (failure) {
        if (!isClosed) {
          emit(EditCheckListState.error(failure.errorHandler.error.message));
        }
      },
    );

    _isLoading = false;
  }

  Future<void> saveFormRecord({
    required int formId,
    int? recordId,
    required String recordJson,
    required bool isSubmitted,
  }) async {
    if (!isClosed) {
      emit(const EditCheckListState.saving());
    }

    final result = await _checkListUsecase.saveFormRecord(
      RequestSaveFormRecord(
        formId: formId,
        recordId: recordId,
        recordJson: recordJson,
        isSubmitted: isSubmitted,
      ),
    );

    if (isClosed) return;

    result.map(
      success: (success) {
        if (!isClosed) {
          emit(
            EditCheckListState.saveSuccess(
              success.data.message ??
                  (isSubmitted
                      ? 'Submitted Successfully'
                      : 'Saved Successfully'),
              success.data.data?.recordId,
            ),
          );
        }
      },
      failure: (failure) {
        if (!isClosed) {
          emit(
            EditCheckListState.saveError(failure.errorHandler.error.message),
          );
        }
      },
    );
  }

  /// Save form record WITH file attachments
  Future<void> saveFormRecordWithFiles({
    required int formId,
    int? recordId,
    required String recordJson,
    required bool isSubmitted,
    List<File>? generalAttachments,
    List<File>? additionalVisitAttachments,
  }) async {
    if (!isClosed) {
      emit(const EditCheckListState.saving());
    }

    final result = await _checkListUsecase.saveFormRecordWithFiles(
      formId: formId,
      recordId: recordId,
      recordJson: recordJson,
      isSubmitted: isSubmitted,
      generalAttachments: generalAttachments,
      additionalVisitAttachments: additionalVisitAttachments,
    );

    if (isClosed) return;

    result.map(
      success: (success) {
        if (!isClosed) {
          emit(
            EditCheckListState.saveSuccess(
              success.data.message ??
                  (isSubmitted
                      ? 'Submitted Successfully'
                      : 'Saved Successfully'),
              success.data.data?.recordId,
            ),
          );
        }
      },
      failure: (failure) {
        if (!isClosed) {
          emit(
            EditCheckListState.saveError(failure.errorHandler.error.message),
          );
        }
      },
    );
  }
}
