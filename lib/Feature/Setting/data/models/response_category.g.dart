// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryResponse _$CategoryResponseFromJson(Map<String, dynamic> json) =>
    CategoryResponse(
      isPassed: json['isPassed'] as bool,
      message: json['message'] as String,
      data: CategoryData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CategoryResponseToJson(CategoryResponse instance) =>
    <String, dynamic>{
      'isPassed': instance.isPassed,
      'message': instance.message,
      'data': instance.data,
    };

CategoryData _$CategoryDataFromJson(Map<String, dynamic> json) => CategoryData(
  list: (json['list'] as List<dynamic>)
      .map((e) => CategoryItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  page: (json['page'] as num).toInt(),
  pageSize: (json['pageSize'] as num).toInt(),
  total: (json['total'] as num).toInt(),
  pages: (json['pages'] as num).toInt(),
);

Map<String, dynamic> _$CategoryDataToJson(CategoryData instance) =>
    <String, dynamic>{
      'list': instance.list,
      'page': instance.page,
      'pageSize': instance.pageSize,
      'total': instance.total,
      'pages': instance.pages,
    };

CategoryItem _$CategoryItemFromJson(Map<String, dynamic> json) => CategoryItem(
  categoryId: (json['category_Id'] as num).toInt(),
  categoryName: json['category_Name'] as String,
  checklistsCount: (json['checklists_Count'] as num).toInt(),
  color: json['color'] as String,
);

Map<String, dynamic> _$CategoryItemToJson(CategoryItem instance) =>
    <String, dynamic>{
      'category_Id': instance.categoryId,
      'category_Name': instance.categoryName,
      'checklists_Count': instance.checklistsCount,
      'color': instance.color,
    };
