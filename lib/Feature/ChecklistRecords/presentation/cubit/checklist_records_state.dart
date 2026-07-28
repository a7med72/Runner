import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/response_checklist_records.dart';

part 'checklist_records_state.freezed.dart';

@freezed
class ChecklistRecordsState with _$ChecklistRecordsState {
  const factory ChecklistRecordsState.initial() = _Initial;
  const factory ChecklistRecordsState.loading() = _Loading;
  const factory ChecklistRecordsState.loaded(
    ChecklistRecordsResponse response,
  ) = _Loaded;
  const factory ChecklistRecordsState.error(String message) = _Error;
}
