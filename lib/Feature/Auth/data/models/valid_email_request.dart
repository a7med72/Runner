import 'package:json_annotation/json_annotation.dart';

part 'valid_email_request.g.dart';

@JsonSerializable()
class VerifyAccountRequest {
  @JsonKey(name: 'Username')
  final String username;

  final String appName;

  const VerifyAccountRequest({required this.username, required this.appName});

  factory VerifyAccountRequest.fromJson(Map<String, dynamic> json) =>
      _$VerifyAccountRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyAccountRequestToJson(this);
}
