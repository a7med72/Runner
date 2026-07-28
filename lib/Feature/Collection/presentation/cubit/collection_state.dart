import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/response_forms.dart';

part 'collection_state.freezed.dart';

@freezed
class CollectionState with _$CollectionState {
  const factory CollectionState.initial() = _Initial;
  const factory CollectionState.loading() = _Loading;
  const factory CollectionState.getCategory(FormsResponse response) =
      _GetCollection;
  const factory CollectionState.error(String message) = _Error;
}
