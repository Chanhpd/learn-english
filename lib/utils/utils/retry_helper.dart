import 'package:retry/retry.dart';
import '../../core/error/exceptions.dart';

class RetryHelper {
  static const RetryOptions _defaultRetryOptions = RetryOptions(
    maxAttempts: 3,
    delayFactor: Duration(seconds: 1),
    randomizationFactor: 0.25,
    maxDelay: Duration(seconds: 5),
  );

  static Future<T> executeWithRetry<T>(
    Future<T> Function() operation, {
    RetryOptions? retryOptions,
    bool Function(Exception)? retryIf,
  }) async {
    final options = retryOptions ?? _defaultRetryOptions;

    return retry(
      operation,
      retryIf: retryIf ?? _shouldRetry,
      maxAttempts: options.maxAttempts,
    );
  }

  static bool _shouldRetry(Exception exception) {
    if (exception is ApiException) {
      switch (exception.code) {
        case 'TIMEOUT':
        case 'NO_INTERNET':
        case 'CONNECTION_ERROR':
          return true;

        // Retry on server errors (5xx)
        case 'SERVER_ERROR':
          return exception.statusCode != null && exception.statusCode! >= 500;

        // Don't retry on client errors (4xx)
        case 'BAD_REQUEST':
        case 'UNAUTHORIZED':
        case 'FORBIDDEN':
        case 'NOT_FOUND':
        case 'VALIDATION_ERROR':
          return false;

        default:
          return false;
      }
    }

    return false;
  }

  static Future<T> executeAuthWithRetry<T>(
    Future<T> Function() operation,
  ) async {
    return executeWithRetry(
      operation,
      retryOptions: const RetryOptions(
        maxAttempts: 2,
        delayFactor: Duration(milliseconds: 500),
      ),
      retryIf: (exception) {
        if (exception is ApiException) {
          return [
            'TIMEOUT',
            'NO_INTERNET',
            'CONNECTION_ERROR',
          ].contains(exception.code);
        }
        return false;
      },
    );
  }
}
