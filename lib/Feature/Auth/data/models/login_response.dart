import 'package:json_annotation/json_annotation.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginResponse {
  final String? message;
  @JsonKey(name: 'data')
  final dynamic data;
  final bool isPassed;

  const LoginResponse({this.message, this.data, required this.isPassed});

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);

  // Helper getters for when data has login information
  LoginData? get loginData {
    if (data is Map<String, dynamic>) {
      try {
        return LoginData.fromJson(data as Map<String, dynamic>);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  String? get token {
    if (data is Map<String, dynamic>) {
      final map = data as Map<String, dynamic>;
      // Try both 'resetToken' and 'token' fields
      return map['resetToken']?.toString() ?? map['token']?.toString();
    }
    return null;
  }
}

@JsonSerializable()
class LoginData {
  @JsonKey(name: 'userId')
  final dynamic userId;
  @JsonKey(name: 'resetToken')
  final dynamic resetToken;
  @JsonKey(name: 'token_ExpireDate')
  final dynamic tokenExpireDate;
  @JsonKey(name: 'username')
  final dynamic username;
  @JsonKey(name: 'userEmail')
  final dynamic userEmail;
  @JsonKey(name: 'userType')
  final dynamic userType;
  @JsonKey(name: 'url')
  final dynamic url;

  LoginData({
    this.userId,
    this.resetToken,
    this.tokenExpireDate,
    this.username,
    this.userEmail,
    this.userType,
    this.url,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) =>
      _$LoginDataFromJson(json);

  Map<String, dynamic> toJson() => _$LoginDataToJson(this);
}
