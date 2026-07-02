// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'valid_email_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyAccountResponse _$VerifyAccountResponseFromJson(
  Map<String, dynamic> json,
) => VerifyAccountResponse(
  data: json['data'],
  isPassed: json['isPassed'] as bool,
  message: json['message'] as String,
);

Map<String, dynamic> _$VerifyAccountResponseToJson(
  VerifyAccountResponse instance,
) => <String, dynamic>{
  'data': instance.data,
  'isPassed': instance.isPassed,
  'message': instance.message,
};

VerifyAccountData _$VerifyAccountDataFromJson(Map<String, dynamic> json) =>
    VerifyAccountData(
      authType: json['authType'],
      url: json['url'],
      loginData: json['loginData'],
      username: json['username'],
    );

Map<String, dynamic> _$VerifyAccountDataToJson(VerifyAccountData instance) =>
    <String, dynamic>{
      'authType': instance.authType,
      'url': instance.url,
      'loginData': instance.loginData,
      'username': instance.username,
    };
