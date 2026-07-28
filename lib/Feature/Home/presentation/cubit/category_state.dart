import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/response_category.dart';

part 'category_state.freezed.dart';

@freezed
class CategoryState with _$CategoryState {
  const factory CategoryState.initial() = _Initial;
  const factory CategoryState.loading() = _Loading;
  const factory CategoryState.getCategory(CategoryResponse response) =
      _GetCategory;
  const factory CategoryState.error(String message) = _Error;
}
