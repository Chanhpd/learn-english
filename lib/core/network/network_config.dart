// import 'package:dio/dio.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:logger/logger.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../shared/utils/logger.dart';
//
// class NetworkConfig {
//   static const String contentType = 'application/json';
//   static const int connectTimeout = 30000; // 30 seconds
//   static const int receiveTimeout = 30000; // 30 seconds
//   static const int sendTimeout = 30000; // 30 seconds
//
//   // Environment-based API URLs
//   static String get baseUrl {
//     final environment = dotenv.env['ENVIRONMENT'] ?? 'development';
//
//     String envKey;
//     switch (environment) {
//       case 'production':
//         envKey = 'API_BASE_URL_PROD';
//         break;
//       case 'staging':
//         envKey = 'API_BASE_URL_STAGING';
//         break;
//       default:
//         envKey = 'API_BASE_URL_DEV';
//         break;
//     }
//
//     final baseUrl = dotenv.env[envKey]?.trim();
//
//     if (baseUrl == null || baseUrl.isEmpty) {
//       logger.e('Missing environment variable "$envKey"');
//       throw StateError(
//         'Missing or empty environment variable "$envKey" for environment "$environment". '
//         'Please ensure the variable is properly set in your .env file.',
//       );
//     }
//
//     logger.d('Using base URL: $baseUrl (env: $environment)');
//     return baseUrl;
//   }
//
//   // Headers
//   static Map<String, String> get defaultHeaders => {
//     'Content-Type': contentType,
//     'Accept': contentType,
//   };
// }
//
// class AuthInterceptor extends Interceptor {
//   final SharedPreferences _prefs;
//   static const String _refreshFlag = '__is_refresh_request__';
//
//   AuthInterceptor(this._prefs, Logger logger);
//
//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
//     // Skip adding auth token for refresh requests to avoid infinite loops
//     if (options.extra[_refreshFlag] == true) {
//       return super.onRequest(options, handler);
//     }
//
//     // Add auth token to request
//     final token = _prefs.getString('access_token');
//     if (token != null) {
//       options.headers['Authorization'] = 'Bearer $token';
//       logger.api('Added auth token to request');
//     } else {
//       logger.api('No auth token available');
//     }
//
//     logger.api('Request: ${options.method} ${options.uri}');
//     logger.d('Headers: ${options.headers}');
//     if (options.data != null) {
//       logger.d('Body: ${options.data}');
//     }
//
//     super.onRequest(options, handler);
//   }
//
//   @override
//   void onResponse(Response response, ResponseInterceptorHandler handler) {
//     logger.api('Response: ${response.statusCode} ${response.requestOptions.uri}');
//     logger.d('Response data: ${response.data}');
//     super.onResponse(response, handler);
//   }
//
//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) async {
//     logger.e('API Error: ${err.message}');
//     logger.e('Status Code: ${err.response?.statusCode}');
//     logger.e('Error Data: ${err.response?.data}');
//
//     if (err.response?.statusCode == 401 &&
//         err.requestOptions.extra[_refreshFlag] != true) {
//       logger.api('Attempting token refresh due to 401 error');
//
//       final refreshToken = _prefs.getString('refresh_token');
//       if (refreshToken != null) {
//         try {
//           final newToken = await _refreshToken(
//             refreshToken,
//             err.requestOptions.cancelToken,
//           );
//           if (newToken != null) {
//             await _prefs.setString('access_token', newToken);
//             logger.success('Token refreshed successfully');
//
//             final originalOptions = err.requestOptions;
//             originalOptions.headers['Authorization'] = 'Bearer $newToken';
//
//             final retryDio = Dio();
//             retryDio.options.baseUrl = originalOptions.baseUrl;
//             retryDio.options.connectTimeout = const Duration(
//               milliseconds: NetworkConfig.connectTimeout,
//             );
//             retryDio.options.receiveTimeout = const Duration(
//               milliseconds: NetworkConfig.receiveTimeout,
//             );
//             retryDio.options.sendTimeout = const Duration(
//               milliseconds: NetworkConfig.sendTimeout,
//             );
//             retryDio.options.headers.addAll(NetworkConfig.defaultHeaders);
//
//             retryDio.interceptors.add(LoggerInterceptor());
//
//             logger.api('Retrying original request with new token');
//             final response = await retryDio.fetch(originalOptions);
//             return handler.resolve(response);
//           } else {
//             logger.w('Token refresh failed - clearing tokens');
//             await _prefs.remove('access_token');
//             await _prefs.remove('refresh_token');
//           }
//         } catch (e) {
//           logger.e('Token refresh failed: $e');
//           await _prefs.remove('access_token');
//           await _prefs.remove('refresh_token');
//         }
//       } else {
//         logger.w('No refresh token available');
//       }
//     }
//
//     super.onError(err, handler);
//   }
//
//   Future<String?> _refreshToken(
//     String refreshToken,
//     CancelToken? cancelToken,
//   ) async {
//     try {
//       logger.api('Attempting to refresh token');
//
//       final refreshDio = Dio(
//         BaseOptions(
//           baseUrl: NetworkConfig.baseUrl,
//           connectTimeout: const Duration(milliseconds: NetworkConfig.connectTimeout),
//           receiveTimeout: const Duration(milliseconds: NetworkConfig.receiveTimeout),
//           sendTimeout: const Duration(milliseconds: NetworkConfig.sendTimeout),
//           headers: NetworkConfig.defaultHeaders,
//         ),
//       );
//
//       refreshDio.interceptors.add(LoggerInterceptor());
//
//       final response = await refreshDio.post(
//         '/auth/refresh',
//         data: {'refresh_token': refreshToken},
//         cancelToken: cancelToken,
//         options: Options(extra: {_refreshFlag: true}),
//       );
//
//       if (response.statusCode == 200) {
//         logger.success('Token refresh successful');
//         return response.data['access_token'];
//       } else if (response.statusCode == 401) {
//         logger.w('Refresh token is invalid or expired');
//         return null;
//       }
//     } catch (e) {
//       if (e is DioException && e.response?.statusCode == 401) {
//         logger.w('Refresh token rejected by server: ${e.response?.data}');
//         return null;
//       }
//       logger.e('Failed to refresh token: $e');
//     }
//     return null;
//   }
// }
//
// class LoggerInterceptor extends Interceptor {
//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
//     if (kDebugMode) {
//       logger.api('📤 REQUEST: ${options.method} ${options.uri}');
//       logger.d('Headers: ${options.headers}');
//       if (options.data != null) {
//         logger.d('Body: ${options.data}');
//       }
//     }
//     super.onRequest(options, handler);
//   }
//
//   @override
//   void onResponse(Response response, ResponseInterceptorHandler handler) {
//     if (kDebugMode) {
//       logger.api('📥 RESPONSE: ${response.statusCode} ${response.requestOptions.uri}');
//       logger.performance(
//         'API Call: ${response.requestOptions.method} ${response.requestOptions.path}',
//         Duration(milliseconds: response.requestOptions.receiveTimeout?.inMilliseconds ?? 0),
//       );
//       logger.d('Response data: ${response.data}');
//     }
//     super.onResponse(response, handler);
//   }
//
//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) {
//     if (kDebugMode) {
//       logger.e('❌ ERROR: ${err.message}');
//       logger.e('Status: ${err.response?.statusCode}');
//       logger.e('Data: ${err.response?.data}');
//     }
//     super.onError(err, handler);
//   }
// }
