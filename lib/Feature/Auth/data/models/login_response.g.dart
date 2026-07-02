// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    LoginResponse(
      message: json['message'] as String,
      data: json['data'],
      isPassed: json['isPassed'] as bool,
    );

Map<String, dynamic> _$LoginResponseToJson(LoginResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
      'isPassed': instance.isPassed,
    };

LoginData _$LoginDataFromJson(Map<String, dynamic> json) => LoginData(
  token: json['token'],
  refreshToken: json['refresh_token'],
  username: json['username'],
  email: json['email'],
  authType: json['authType'],
  url: json['url'],
);

Map<String, dynamic> _$LoginDataToJson(LoginData instance) => <String, dynamic>{
  'token': instance.token,
  'refresh_token': instance.refreshToken,
  'username': instance.username,
  'email': instance.email,
  'authType': instance.authType,
  'url': instance.url,
};
