import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_error_model.g.dart';

@JsonSerializable()
class ApiErrorModel extends Equatable {
  final String message;
  final int code;

  const ApiErrorModel({required this.message, required this.code});

  factory ApiErrorModel.empty() {
    return const ApiErrorModel(message: '', code: -1);
  }

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);

  ApiErrorModel copyWith({String? message, int? code}) {
    return ApiErrorModel(
      message: message ?? this.message,
      code: code ?? this.code,
    );
  }

  @override
  List<Object> get props => [message, code];

  @override
  String toString() {
    return '''
ApiErrorModel(
  code: $code,
  message: $message
)
''';
  }
}
