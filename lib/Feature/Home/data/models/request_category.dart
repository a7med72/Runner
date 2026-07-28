import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_category.g.dart';

@JsonSerializable()
class RequestCategory {
  final int pageIndex;
  final int pageSize;
  const RequestCategory({required this.pageIndex, required this.pageSize});
  factory RequestCategory.fromJson(Map<String, dynamic> json) =>
      _$RequestCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$RequestCategoryToJson(this);
}
