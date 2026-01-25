import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final String? code;
  final dynamic data;

  const ApiException({
    required this.message,
    this.statusCode,
    this.code,
    this.data,
  });

  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message: 'Connection timeout. Please check your internet connection.',
          code: 'TIMEOUT',
        );

      case DioExceptionType.badResponse:
        return ApiException._fromResponse(error.response);

      case DioExceptionType.cancel:
        return const ApiException(
          message: 'Request was cancelled',
          code: 'CANCELLED',
        );

      case DioExceptionType.connectionError:
        return const ApiException(
          message: 'No internet connection',
          code: 'NO_INTERNET',
        );

      case DioExceptionType.badCertificate:
        return const ApiException(
          message: 'Certificate error',
          code: 'CERTIFICATE_ERROR',
        );

      case DioExceptionType.unknown:
        return ApiException(
          message: error.message ?? 'Unknown error occurred',
          code: 'UNKNOWN',
        );
    }
  }

  factory ApiException._fromResponse(Response? response) {
    if (response == null) {
      return const ApiException(
        message: 'Unknown error occurred',
        code: 'UNKNOWN',
      );
    }

    final statusCode = response.statusCode ?? 0;
    final data = response.data;

    // Try to extract error message from response
    String message = 'Unknown error occurred';
    String? code;

    if (data is Map<String, dynamic>) {
      message =
          data['message'] ??
          data['error'] ??
          data['detail'] ??
          'Unknown error occurred';
      code = data['code']?.toString();
    }

    switch (statusCode) {
      case 400:
        return ApiException(
          message: message.isEmpty ? 'Bad request' : message,
          statusCode: statusCode,
          code: code ?? 'BAD_REQUEST',
          data: data,
        );

      case 401:
        return ApiException(
          message: message.isEmpty ? 'Unauthorized' : message,
          statusCode: statusCode,
          code: code ?? 'UNAUTHORIZED',
          data: data,
        );

      case 403:
        return ApiException(
          message: message.isEmpty ? 'Access forbidden' : message,
          statusCode: statusCode,
          code: code ?? 'FORBIDDEN',
          data: data,
        );

      case 404:
        return ApiException(
          message: message.isEmpty ? 'Resource not found' : message,
          statusCode: statusCode,
          code: code ?? 'NOT_FOUND',
          data: data,
        );

      case 422:
        return ApiException(
          message: message.isEmpty ? 'Validation error' : message,
          statusCode: statusCode,
          code: code ?? 'VALIDATION_ERROR',
          data: data,
        );

      case 500:
        return ApiException(
          message: message.isEmpty ? 'Internal server error' : message,
          statusCode: statusCode,
          code: code ?? 'SERVER_ERROR',
          data: data,
        );

      default:
        return ApiException(
          message: message,
          statusCode: statusCode,
          code: code ?? 'HTTP_ERROR',
          data: data,
        );
    }
  }

  @override
  String toString() {
    return 'ApiException{message: $message, statusCode: $statusCode, code: $code}';
  }
}
