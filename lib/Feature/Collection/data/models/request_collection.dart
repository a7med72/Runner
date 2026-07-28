import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_collection.g.dart';

@JsonSerializable()
class RequestCollection {
  final int categoryId;
  final int userId;
  // final int formId;
  final int pageIndex;
  final int pageSize;
  const RequestCollection({required this.pageIndex, required this.pageSize, required this.categoryId, required this.userId, });
  factory RequestCollection.fromJson(Map<String, dynamic> json) =>
      _$RequestCollectionFromJson(json);

  Map<String, dynamic> toJson() => _$RequestCollectionToJson(this);
}
