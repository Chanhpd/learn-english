import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../utils/logger.dart';

/// HTTP Interceptor để log chi tiết tất cả API requests và responses
/// Giúp debug vấn đề tốc độ API
class HttpLoggingClient extends http.BaseClient {
  final http.Client _inner;
  final MyLogger _logger;
  final bool _logRequestBody;
  final bool _logResponseBody;

  HttpLoggingClient({
    required http.Client innerClient,
    required MyLogger logger,
    bool logRequestBody = true,
    bool logResponseBody = true,
  }) : _inner = innerClient,
       _logger = logger,
       _logRequestBody = logRequestBody,
       _logResponseBody = logResponseBody;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    // Log request details
    _logRequest(request);

    // Measure request time
    final stopwatch = Stopwatch()..start();

    try {
      final response = await _inner.send(request);
      stopwatch.stop();

      // Convert StreamedResponse to regular Response to read body
      final responseBody = await response.stream.bytesToString();
      
      // Log response details
      _logResponse(response, stopwatch.elapsed, responseBody);

      // Return new StreamedResponse with same body
      return http.StreamedResponse(
        Stream.value(utf8.encode(responseBody)),
        response.statusCode,
        contentLength: responseBody.length,
        request: response.request,
        headers: response.headers,
        isRedirect: response.isRedirect,
        persistentConnection: response.persistentConnection,
        reasonPhrase: response.reasonPhrase,
      );
    } catch (e) {
      stopwatch.stop();
      _logger.e('❌ API REQUEST ERROR: ${request.method} ${request.url}');
      _logger.e('Error: $e');
      _logger.e('Duration: ${stopwatch.elapsedMilliseconds}ms');
      rethrow;
    }
  }

  void _logRequest(http.BaseRequest request) {
    _logger.api('📤 REQUEST START');
    _logger.d('Method: ${request.method}');
    _logger.d('URL: ${request.url}');

    if (request.headers.isNotEmpty) {
      _logger.d('Headers: ${_sanitizeHeaders(request.headers)}');
    }

    if (_logRequestBody &&
        request is http.Request &&
        request.bodyBytes.isNotEmpty) {
      try {
        final body = String.fromCharCodes(request.bodyBytes);
        _logger.d('Body: $body');
      } catch (e) {
        _logger.d('Body: [Binary data]');
      }
    }
  }

  void _logResponse(
    http.StreamedResponse response,
    Duration duration,
    String responseBody,
  ) {
    _logger.api('📥 RESPONSE RECEIVED');
    _logger.d('Status Code: ${response.statusCode}');
    _logger.d('URL: ${response.request?.url}');
    _logger.d('Duration: ${duration.inMilliseconds}ms');
    _logger.performance('API Call', duration);

    if (response.headers.isNotEmpty) {
      _logger.d('Response Headers: ${response.headers}');
    }

    if (_logResponseBody && responseBody.isNotEmpty) {
      try {
        final displayBody = responseBody.length > 500
            ? '${responseBody.substring(0, 500)}...'
            : responseBody;
        _logger.d('Response Body: $displayBody');
      } catch (e) {
        _logger.d('Response Body: [Unable to parse]');
      }
    }
  }

  /// Sanitize headers to remove sensitive data
  Map<String, String> _sanitizeHeaders(Map<String, String> headers) {
    final sanitized = Map<String, String>.from(headers);
    if (sanitized.containsKey('Authorization')) {
      sanitized['Authorization'] = '***REDACTED***';
    }
    if (sanitized.containsKey('Cookie')) {
      sanitized['Cookie'] = '***REDACTED***';
    }
    return sanitized;
  }
}

/// Wrapper function để tạo logging client dễ dàng
http.Client createLoggingHttpClient({
  http.Client? baseClient,
  MyLogger? logger,
}) {
  return HttpLoggingClient(
    innerClient: baseClient ?? http.Client(),
    logger: logger ?? MyLogger(),
    logRequestBody: true,
    logResponseBody: true,
  );
}
