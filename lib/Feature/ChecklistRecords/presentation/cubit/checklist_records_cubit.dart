import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Auth/data/datasources/auth_local_datasource.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/models/request_checklist_records.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/models/response_checklist_records.dart';
import 'package:runnerapp/Feature/ChecklistRecords/domain/usecases/checklist_records_usecase.dart';
import 'package:runnerapp/Feature/ChecklistRecords/presentation/cubit/checklist_records_state.dart';

import '../../../../core/Network/api_result.dart';

class ChecklistRecordsCubit extends Cubit<ChecklistRecordsState> {
  final ChecklistRecordsUsecase _usecase;

  ChecklistRecordsCubit(this._usecase, AuthLocalDataSource authLocalDataSource)
    : super(const ChecklistRecordsState.initial());

  int _currentPage = 1;
  final int _pageSize = 10;
  bool _isLoading = false;
  bool _hasMore = true;

  final List<ChecklistRecordItem> _records = [];
  List<ChecklistRecordItem> get records => _records;
  bool get hasMore => _hasMore;

  Future<void> refresh({required int formId, required int recordStatus}) async {
    _currentPage = 1;
    _hasMore = true;
    _records.clear();
    if (!isClosed) {
      emit(const ChecklistRecordsState.loading());
    }
    await _loadPage(formId: formId, recordStatus: recordStatus);
  }

  Future<void> loadMore({
    required int formId,
    required int recordStatus,
  }) async {
    if (_isLoading || !_hasMore) return;
    await _loadPage(formId: formId, recordStatus: recordStatus);
  }

  Future<void> _loadPage({
    required int formId,
    required int recordStatus,
  }) async {
    _isLoading = true;

    final request = RequestChecklistRecords(
      formId: formId,
      recordStatus: recordStatus,
      pageIndex: _currentPage,
      pageSize: _pageSize,
    );

    final result = await _usecase.call(request);

    // Check if cubit is still open before emitting
    if (isClosed) {
      _isLoading = false;
      return;
    }

    result.map(
      success: (success) {
        final response = success.data;
        _records.addAll(response.data?.list ?? []);
        _hasMore = _currentPage < (response.data?.pages ?? 0);
        _currentPage++;
        if (!isClosed) {
          emit(ChecklistRecordsState.loaded(response));
        }
      },
      failure: (failure) {
        if (!isClosed) {
          emit(ChecklistRecordsState.error(failure.errorHandler.error.message));
        }
      },
    );

    _isLoading = false;
  }
}
