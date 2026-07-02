// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'valid_email_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyAccountRequest _$VerifyAccountRequestFromJson(
  Map<String, dynamic> json,
) => VerifyAccountRequest(
  username: json['Username'] as String,
  appName: json['appName'] as String,
);

Map<String, dynamic> _$VerifyAccountRequestToJson(
  VerifyAccountRequest instance,
) => <String, dynamic>{
  'Username': instance.username,
  'appName': instance.appName,
};
