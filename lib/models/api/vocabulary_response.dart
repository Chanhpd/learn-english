import 'package:equatable/equatable.dart';
import '../entities/Word.dart';

class VocabularyResponse extends Equatable {
  final bool success;
  final String message;
  final List<Word> data;

  const VocabularyResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory VocabularyResponse.fromJson(Map<String, dynamic> json) {
    return VocabularyResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((item) => Word.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.map((word) => word.toJson()).toList(),
    };
  }

  VocabularyResponse copyWith({
    bool? success,
    String? message,
    List<Word>? data,
  }) {
    return VocabularyResponse(
      success: success ?? this.success,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  @override
  List<Object?> get props => [success, message, data];
}

class ApiError extends Equatable {
  final String message;
  final int? statusCode;
  final String? errorCode;

  const ApiError({
    required this.message,
    this.statusCode,
    this.errorCode,
  });

  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      message: json['message'] as String? ?? 'Unknown error',
      statusCode: json['status_code'] as int?,
      errorCode: json['error_code'] as String?,
    );
  }

  @override
  List<Object?> get props => [message, statusCode, errorCode];
}
