import 'dart:convert';
import 'package:http/http.dart' as http;
import '../commons/app_constrant.dart';
import '../models/response/category_response.dart';
import '../models/response/topic_list_response.dart';
import '../utils/logger.dart';
import '../core/network/http_logging_interceptor.dart';

final _logger = MyLogger();

/// Service để gọi API liên quan đến Categories và Subcategories
/// Tuân theo Single Responsibility Principle - chỉ xử lý API calls
class CategoryApiService {
  final http.Client _client;
  final String _baseUrl;
  final String _ipApiUrl;

  CategoryApiService({
    http.Client? client,
    String? baseUrl,
    String? ipApiUrl,
  })  : _client = client ?? HttpLoggingClient(
          innerClient: http.Client(),
          logger: _logger,
        ),
        _baseUrl = baseUrl ?? AppConstant.baseUrl,
        _ipApiUrl = ipApiUrl ?? AppConstant.ipApiUrl;

  /// Lấy danh sách subcategories theo category ID
  /// 
  /// Endpoint: GET /api/categories/:categoryId/subcategories
  /// Example: /api/categories/690ca40d9394b6921b501245/subcategories
  /// 
  /// Returns: SubcategoriesResponse chứa danh sách HSK levels
  /// Throws: Exception nếu có lỗi network hoặc API error
  Future<SubcategoriesResponse> getSubcategories(String categoryId) async {
    try {
      final url = Uri.parse('$_baseUrl/api/categories/$categoryId/subcategories');

      final response = await _client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return SubcategoriesResponse.fromJson(data);
      } else {
        throw Exception(
          data['message'] ?? 'Failed to load subcategories: ${response.statusCode}',
        );
      }
    } on FormatException catch (e) {
      throw Exception('Invalid JSON format: ${e.message}');
    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }

  /// Lấy danh sách topics theo subcategory ID
  /// 
  /// Endpoint: GET /api/categories/:subcategoryId/topics
  /// Example: /api/categories/690ca40e9394b6921b50124a/topics
  /// 
  /// Returns: SubcategoriesResponse (reuse same model structure)
  /// Throws: Exception nếu có lỗi network hoặc API error
  Future<SubcategoriesResponse> getTopicsBySubcategory(String subcategoryId) async {
    try {
      final url = Uri.parse('$_baseUrl/api/categories/$subcategoryId/topics');

      final response = await _client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return SubcategoriesResponse.fromJson(data);
      } else {
        throw Exception(
          data['message'] ?? 'Failed to load topics: ${response.statusCode}',
        );
      }
    } on FormatException catch (e) {
      throw Exception('Invalid JSON format: ${e.message}');
    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }

  /// Dispose resources
  void dispose() {
    _client.close();
  }

  /// Lấy danh sách topics theo HSK level
  /// 
  /// Endpoint: GET /api/topics?level={level}
  /// Example: /api/topics?level=HSK1
  /// 
  /// [level] - HSK level code (HSK1, HSK2, HSK3, HSK4, HSK5, HSK6)
  /// Returns: TopicListResponse chứa danh sách topics
  /// Throws: Exception nếu có lỗi network hoặc API error
  Future<TopicListResponse> getTopicsByLevel(String level) async {
    try {
      final url = Uri.parse('${_ipApiUrl}api/topics').replace(
        queryParameters: {'level': level},
      );

      logger.i('[API] Calling: $url');
      logger.i('[API] Level: $level');
      logger.i('[API] Base URL: $_ipApiUrl');

      final response = await _client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      logger.i('[API] Status Code: ${response.statusCode}');
      logger.d('[API] Response Body: ${response.body}');

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        logger.i('[API] Success - Parsing response...');
        final topicResponse = TopicListResponse.fromJson(data);
        logger.i('[API] Topics count: ${topicResponse.data.length}');
        return topicResponse;
      } else {
        logger.e('[API] Error: ${response.statusCode}');
        throw Exception(
          data['message'] ?? 'Failed to load topics: ${response.statusCode}',
        );
      }
    } on FormatException catch (e) {
      logger.e('[API] JSON Parse Error: ${e.message}');
      throw Exception('Invalid JSON format: ${e.message}');
    } on http.ClientException catch (e) {
      logger.e('[API] Network Error: ${e.message}');
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      logger.e('[API] Unexpected Error: ${e.toString()}');
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }
}
