import 'package:json_annotation/json_annotation.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginResponse {
  final String message;
  @JsonKey(name: 'data')
  final dynamic data;
  final bool isPassed;

  const LoginResponse({
    required this.message,
    this.data,
    required this.isPassed,
  });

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
      return map['token']?.toString();
    }
    return null;
  }
}

@JsonSerializable()
class LoginData {
  @JsonKey(name: 'token')
  final dynamic token;
  @JsonKey(name: 'refresh_token')
  final dynamic refreshToken;
  @JsonKey(name: 'username')
  final dynamic username;
  @JsonKey(name: 'email')
  final dynamic email;
  @JsonKey(name: 'authType')
  final dynamic authType;
  @JsonKey(name: 'url')
  final dynamic url;

  LoginData({
    this.token,
    this.refreshToken,
    this.username,
    this.email,
    this.authType,
    this.url,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) =>
      _$LoginDataFromJson(json);

  Map<String, dynamic> toJson() => _$LoginDataToJson(this);
}
