import 'package:json_annotation/json_annotation.dart';

part 'response_category.g.dart';

@JsonSerializable()
class CategoryResponse {
  final bool isPassed;
  final String message;
  final CategoryData data;

  CategoryResponse({
    required this.isPassed,
    required this.message,
    required this.data,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryResponseToJson(this);
}

@JsonSerializable()
class CategoryData {
  final List<CategoryItem> list;
  final int page;
  final int pageSize;
  final int total;
  final int pages;

  CategoryData({
    required this.list,
    required this.page,
    required this.pageSize,
    required this.total,
    required this.pages,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDataToJson(this);
}

@JsonSerializable()
class CategoryItem {
  @JsonKey(name: 'category_Id')
  final int categoryId;

  @JsonKey(name: 'category_Name')
  final String categoryName;

  @JsonKey(name: 'checklists_Count')
  final int checklistsCount;

  final String color;

  CategoryItem({
    required this.categoryId,
    required this.categoryName,
    required this.checklistsCount,
    required this.color,
  });

  factory CategoryItem.fromJson(Map<String, dynamic> json) =>
      _$CategoryItemFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryItemToJson(this);
}
