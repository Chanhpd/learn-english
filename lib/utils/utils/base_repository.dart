import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../logger.dart';
import '../utils/result.dart';

abstract class BaseRepository {
  Future<Result<T>> safeApiCall<T>(
    Future<T> Function() apiCall, {
    String? operationName,
  }) async {
    final stopwatch = Stopwatch()..start();
    final operation = operationName ?? 'API operation';
    
    try {
      logger.repository('Starting $operation');
      
      final result = await apiCall();
      stopwatch.stop();
      
      logger.performance(operation, stopwatch.elapsed);
      logger.success('$operation completed successfully');
      
      return Success(result);
    } on ApiException catch (e) {
      stopwatch.stop();
      
      logger.e('$operation failed with ApiException: ${e.message}');
      logger.d('Error details - Code: ${e.code}, Status: ${e.statusCode}');
      
      return Failed(_mapApiExceptionToFailure(e));
    } catch (e) {
      stopwatch.stop();
      
      logger.e('$operation failed with unexpected error: $e');
      
      return Failed(UnknownFailure(message: e.toString()));
    }
  }

  Failure _mapApiExceptionToFailure(ApiException exception) {
    switch (exception.code) {
      case 'TIMEOUT':
      case 'NO_INTERNET':
        return NetworkFailure(message: exception.message, code: exception.code);

      case 'UNAUTHORIZED':
      case 'FORBIDDEN':
        return AuthFailure(message: exception.message, code: exception.code);

      case 'BAD_REQUEST':
      case 'VALIDATION_ERROR':
        return ValidationFailure(
          message: exception.message,
          code: exception.code,
        );

      case 'NOT_FOUND':
      case 'SERVER_ERROR':
      case 'HTTP_ERROR':
        return ServerFailure(message: exception.message, code: exception.code);

      default:
        return UnknownFailure(message: exception.message, code: exception.code);
    }
  }
}
