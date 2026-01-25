import 'dart:convert';
import 'package:http/http.dart' as http;

import '../commons/app_constrant.dart';
import '../models/response/story_response.dart';
import '../utils/logger.dart';
import '../core/network/http_logging_interceptor.dart';

final _logger = MyLogger();

/// Data Source cho Stories API
/// Chịu trách nhiệm gọi API và parse response
class StoryRemoteDataSource {
  final http.Client _client;
  final String _baseUrl;

  StoryRemoteDataSource({
    http.Client? client,
    String? baseUrl,
  })  : _client = client ?? HttpLoggingClient(
          innerClient: http.Client(),
          logger: _logger,
        ),
        _baseUrl = baseUrl ?? AppConstant.ipApiUrl.replaceAll(RegExp(r'/$'), '');

  /// Lấy danh sách stories với pagination và filters
  /// 
  /// Endpoint: GET /api/stories
  /// Params:
  /// - hskLevel: Filter theo HSK level (HSK1-HSK6)
  /// - search: Tìm kiếm trong title và content
  /// - perPage: Số lượng items mỗi trang (default: 15)
  /// - page: Trang hiện tại (default: 1)
  Future<StoriesResponse> getStories({
    String? hskLevel,
    String? search,
    int perPage = 15,
    int page = 1,
  }) async {
    try {
      // Build query parameters
      final queryParams = <String, String>{
        'per_page': perPage.toString(),
        'page': page.toString(),
      };

      if (hskLevel != null && hskLevel.isNotEmpty) {
        queryParams['hsk_level'] = hskLevel;
      }

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      final uri = Uri.parse('$_baseUrl/api/stories').replace(
        queryParameters: queryParams,
      );

      _logger.i('Fetching stories: $uri');

      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        try {
          final responseBody = utf8.decode(response.bodyBytes);
          
          // Clean up potentially malformed HTML content before parsing
          final cleanedBody = _cleanResponseBody(responseBody);
          
          final data = jsonDecode(cleanedBody) as Map<String, dynamic>;
          _logger.i('Stories fetched successfully: ${data['data']?.length ?? 0} items');
          return StoriesResponse.fromJson(data);
        } catch (parseError) {
          _logger.e('Error parsing stories response: $parseError');
          throw Exception('Failed to parse stories: ${parseError.toString()}');
        }
      } else {
        final errorData = jsonDecode(response.body) as Map<String, dynamic>;
        throw Exception(errorData['message'] ?? 'Failed to load stories');
      }
    } catch (e) {
      _logger.e('Error fetching stories: $e');
      throw Exception('Network error: ${e.toString()}');
    }
  }

  /// Lấy chi tiết một story theo slug
  /// 
  /// Endpoint: GET /api/stories/{slug}
  Future<StoryDetailResponse> getStoryBySlug(String slug) async {
    try {
      final uri = Uri.parse('$_baseUrl/api/stories/$slug');

      _logger.i('Fetching story detail: $uri');

      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        try {
          final responseBody = utf8.decode(response.bodyBytes);
          final cleanedBody = _cleanResponseBody(responseBody);
          
          final data = jsonDecode(cleanedBody) as Map<String, dynamic>;
          _logger.i('Story detail fetched successfully: ${data['data']['title_english']}');
          return StoryDetailResponse.fromJson(data);
        } catch (parseError) {
          _logger.e('Error parsing story detail response: $parseError');
          throw Exception('Failed to parse story detail: ${parseError.toString()}');
        }
      } else if (response.statusCode == 404) {
        throw Exception('Story not found');
      } else {
        final errorData = jsonDecode(response.body) as Map<String, dynamic>;
        throw Exception(errorData['message'] ?? 'Failed to load story');
      }
    } catch (e) {
      _logger.e('Error fetching story detail: $e');
      throw Exception('Network error: ${e.toString()}');
    }
  }

  /// Lấy danh sách HSK levels có sẵn
  /// 
  /// Endpoint: GET /api/stories/hsk-levels
  Future<HskLevelsResponse> getHskLevels() async {
    try {
      final uri = Uri.parse('$_baseUrl/api/stories/hsk-levels');

      _logger.i('Fetching HSK levels: $uri');

      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        _logger.i('HSK levels fetched successfully');
        return HskLevelsResponse.fromJson(data);
      } else {
        final errorData = jsonDecode(response.body) as Map<String, dynamic>;
        throw Exception(errorData['message'] ?? 'Failed to load HSK levels');
      }
    } catch (e) {
      _logger.e('Error fetching HSK levels: $e');
      throw Exception('Network error: ${e.toString()}');
    }
  }

  /// Dispose client
  void dispose() {
    _client.close();
  }

  /// Clean response body to handle malformed HTML content
  /// Removes or fixes problematic escape sequences in content_html fields
  String _cleanResponseBody(String responseBody) {
    try {
      // Strategy: Remove content_html field entirely as it causes parsing issues
      // The field contains complex HTML with escape sequences that break JSON parsing
      // We only need chinese_text and pinyin_text for display
      
      final cleaned = responseBody.replaceAllMapped(
        RegExp(r'"content_html"\s*:\s*"[^"]*(?:\\.[^"]*)*"', multiLine: true, dotAll: true),
        (match) => '"content_html":null',
      );
      
      return cleaned;
    } catch (e) {
      _logger.e('Error cleaning response body: $e');
      // If cleaning fails, return original
      return responseBody;
    }
  }
}
