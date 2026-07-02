import 'package:json_annotation/json_annotation.dart';

part 'valid_email_response.g.dart';

@JsonSerializable()
class VerifyAccountResponse {
  @JsonKey(name: 'data')
  final dynamic data;
  final bool isPassed;
  final String message;

  VerifyAccountResponse({
    this.data,
    required this.isPassed,
    required this.message,
  });

  factory VerifyAccountResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyAccountResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyAccountResponseToJson(this);

  // Helper getters for when data has specific structure
  VerifyAccountData? get accountData {
    if (data is Map<String, dynamic>) {
      try {
        return VerifyAccountData.fromJson(data as Map<String, dynamic>);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  String? get username {
    if (data is Map<String, dynamic>) {
      final map = data as Map<String, dynamic>;
      return map['username']?.toString();
    }
    return null;
  }
}

@JsonSerializable()
class VerifyAccountData {
  @JsonKey(name: 'authType')
  final dynamic authType;
  @JsonKey(name: 'url')
  final dynamic url;
  @JsonKey(name: 'loginData')
  final dynamic loginData;
  @JsonKey(name: 'username')
  final dynamic username;

  VerifyAccountData({this.authType, this.url, this.loginData, this.username});

  factory VerifyAccountData.fromJson(Map<String, dynamic> json) =>
      _$VerifyAccountDataFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyAccountDataToJson(this);
}
