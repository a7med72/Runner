// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_collection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestCollection _$RequestCollectionFromJson(Map<String, dynamic> json) =>
    RequestCollection(
      pageIndex: (json['pageIndex'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
      categoryId: (json['categoryId'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
    );

Map<String, dynamic> _$RequestCollectionToJson(RequestCollection instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'userId': instance.userId,
      'pageIndex': instance.pageIndex,
      'pageSize': instance.pageSize,
    };
