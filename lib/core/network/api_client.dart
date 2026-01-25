// import 'package:dio/dio.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:logger/logger.dart';
//
// import '../error/exceptions.dart';
// import 'network_config.dart';
//
// class ApiClient {
//   late final Dio _dio;
//   final Logger _logger = Logger();
//
//   ApiClient({required SharedPreferences prefs, Dio? dio}) {
//     _dio = dio ?? Dio();
//     _setupDio(prefs);
//   }
//
//   void _setupDio(SharedPreferences prefs) {
//     _dio.options = BaseOptions(
//       baseUrl: NetworkConfig.baseUrl,
//       connectTimeout: const Duration(
//         milliseconds: NetworkConfig.connectTimeout,
//       ),
//       receiveTimeout: const Duration(
//         milliseconds: NetworkConfig.receiveTimeout,
//       ),
//       sendTimeout: const Duration(milliseconds: NetworkConfig.sendTimeout),
//       headers: NetworkConfig.defaultHeaders,
//     );
//
//     // Add interceptors
//     _dio.interceptors.addAll([
//       AuthInterceptor(prefs, _logger),
//       LoggerInterceptor(),
//     ]);
//   }
//
//   // GET request
//   Future<Response<T>> get<T>(
//     String path, {
//     Map<String, dynamic>? queryParameters,
//     Options? options,
//     CancelToken? cancelToken,
//   }) async {
//     try {
//       await _checkConnectivity();
//
//       final response = await _dio.get<T>(
//         path,
//         queryParameters: queryParameters,
//         options: options,
//         cancelToken: cancelToken,
//       );
//
//       return response;
//     } on DioException catch (e) {
//       throw ApiException.fromDioError(e);
//     } catch (e) {
//       throw ApiException(message: e.toString(), code: 'UNKNOWN');
//     }
//   }
//
//   // POST request
//   Future<Response<T>> post<T>(
//     String path, {
//     dynamic data,
//     Map<String, dynamic>? queryParameters,
//     Options? options,
//     CancelToken? cancelToken,
//   }) async {
//     try {
//       await _checkConnectivity();
//
//       final response = await _dio.post<T>(
//         path,
//         data: data,
//         queryParameters: queryParameters,
//         options: options,
//         cancelToken: cancelToken,
//       );
//
//       return response;
//     } on DioException catch (e) {
//       throw ApiException.fromDioError(e);
//     } catch (e) {
//       throw ApiException(message: e.toString(), code: 'UNKNOWN');
//     }
//   }
//
//   // PUT request
//   Future<Response<T>> put<T>(
//     String path, {
//     dynamic data,
//     Map<String, dynamic>? queryParameters,
//     Options? options,
//     CancelToken? cancelToken,
//   }) async {
//     try {
//       await _checkConnectivity();
//
//       final response = await _dio.put<T>(
//         path,
//         data: data,
//         queryParameters: queryParameters,
//         options: options,
//         cancelToken: cancelToken,
//       );
//
//       return response;
//     } on DioException catch (e) {
//       throw ApiException.fromDioError(e);
//     } catch (e) {
//       throw ApiException(message: e.toString(), code: 'UNKNOWN');
//     }
//   }
//
//   // PATCH request
//   Future<Response<T>> patch<T>(
//     String path, {
//     dynamic data,
//     Map<String, dynamic>? queryParameters,
//     Options? options,
//     CancelToken? cancelToken,
//   }) async {
//     try {
//       await _checkConnectivity();
//
//       final response = await _dio.patch<T>(
//         path,
//         data: data,
//         queryParameters: queryParameters,
//         options: options,
//         cancelToken: cancelToken,
//       );
//
//       return response;
//     } on DioException catch (e) {
//       throw ApiException.fromDioError(e);
//     } catch (e) {
//       throw ApiException(message: e.toString(), code: 'UNKNOWN');
//     }
//   }
//
//   // DELETE request
//   Future<Response<T>> delete<T>(
//     String path, {
//     dynamic data,
//     Map<String, dynamic>? queryParameters,
//     Options? options,
//     CancelToken? cancelToken,
//   }) async {
//     try {
//       await _checkConnectivity();
//
//       final response = await _dio.delete<T>(
//         path,
//         data: data,
//         queryParameters: queryParameters,
//         options: options,
//         cancelToken: cancelToken,
//       );
//
//       return response;
//     } on DioException catch (e) {
//       throw ApiException.fromDioError(e);
//     } catch (e) {
//       throw ApiException(message: e.toString(), code: 'UNKNOWN');
//     }
//   }
//
//   // File upload
//   Future<Response<T>> uploadFile<T>(
//     String path,
//     String filePath, {
//     String fieldName = 'file',
//     Map<String, dynamic>? data,
//     ProgressCallback? onSendProgress,
//     CancelToken? cancelToken,
//   }) async {
//     try {
//       await _checkConnectivity();
//
//       final formData = FormData.fromMap({
//         ...?data,
//         fieldName: await MultipartFile.fromFile(filePath),
//       });
//
//       final response = await _dio.post<T>(
//         path,
//         data: formData,
//         onSendProgress: onSendProgress,
//         cancelToken: cancelToken,
//       );
//
//       return response;
//     } on DioException catch (e) {
//       throw ApiException.fromDioError(e);
//     } catch (e) {
//       throw ApiException(message: e.toString(), code: 'UNKNOWN');
//     }
//   }
//
//   // Download file
//   Future<Response> downloadFile(
//     String url,
//     String savePath, {
//     ProgressCallback? onReceiveProgress,
//     CancelToken? cancelToken,
//   }) async {
//     try {
//       await _checkConnectivity();
//
//       final response = await _dio.download(
//         url,
//         savePath,
//         onReceiveProgress: onReceiveProgress,
//         cancelToken: cancelToken,
//       );
//
//       return response;
//     } on DioException catch (e) {
//       throw ApiException.fromDioError(e);
//     } catch (e) {
//       throw ApiException(message: e.toString(), code: 'UNKNOWN');
//     }
//   }
//
//   // Check internet connectivity
//   Future<void> _checkConnectivity() async {
//     final connectivityResult = await Connectivity().checkConnectivity();
//     if (connectivityResult.contains(ConnectivityResult.none)) {
//       throw const ApiException(
//         message: 'No internet connection',
//         code: 'NO_INTERNET',
//       );
//     }
//   }
//
//   // Get Dio instance for advanced usage
//   Dio get dio => _dio;
// }
