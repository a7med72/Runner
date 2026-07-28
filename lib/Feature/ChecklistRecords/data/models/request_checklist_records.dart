import 'package:json_annotation/json_annotation.dart';

part 'request_checklist_records.g.dart';

@JsonSerializable()
class RequestChecklistRecords {
  final String? fromCreationDate;
  final String? toCreationDate;
  final int formId;
  final int recordStatus;
  final int pageIndex;
  final int pageSize;

  const RequestChecklistRecords({
    this.fromCreationDate,
    this.toCreationDate,
    required this.formId,
    required this.recordStatus,
    required this.pageIndex,
    required this.pageSize,
  });

  factory RequestChecklistRecords.fromJson(Map<String, dynamic> json) =>
      _$RequestChecklistRecordsFromJson(json);

  Map<String, dynamic> toJson() => _$RequestChecklistRecordsToJson(this);
}
