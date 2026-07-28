// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    LoginResponse(
      message: json['message'] as String?,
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
  userId: json['userId'],
  resetToken: json['resetToken'],
  tokenExpireDate: json['token_ExpireDate'],
  username: json['username'],
  userEmail: json['userEmail'],
  userType: json['userType'],
  url: json['url'],
);

Map<String, dynamic> _$LoginDataToJson(LoginData instance) => <String, dynamic>{
  'userId': instance.userId,
  'resetToken': instance.resetToken,
  'token_ExpireDate': instance.tokenExpireDate,
  'username': instance.username,
  'userEmail': instance.userEmail,
  'userType': instance.userType,
  'url': instance.url,
};
