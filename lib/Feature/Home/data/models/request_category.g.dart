// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestCategory _$RequestCategoryFromJson(Map<String, dynamic> json) =>
    RequestCategory(
      pageIndex: (json['pageIndex'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
    );

Map<String, dynamic> _$RequestCategoryToJson(RequestCategory instance) =>
    <String, dynamic>{
      'pageIndex': instance.pageIndex,
      'pageSize': instance.pageSize,
    };
