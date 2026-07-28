import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/response_editCheckList.dart';
import '../../data/models/visit_types_response.dart';

part 'editCheckList_state.freezed.dart';

@freezed
class EditCheckListState with _$EditCheckListState {
  const factory EditCheckListState.initial() = _Initial;
  const factory EditCheckListState.loading() = _Loading;
  const factory EditCheckListState.getEditCheckList(
    EditCheckListResponse response,
    List<VisitTypeItem> visitTypes,
  ) = _GetEditCheckList;
  const factory EditCheckListState.error(String message) = _Error;
  const factory EditCheckListState.saving() = _Saving;
  const factory EditCheckListState.saveSuccess(String message, int? recordId) =
      _SaveSuccess;
  const factory EditCheckListState.saveError(String message) = _SaveError;
}
