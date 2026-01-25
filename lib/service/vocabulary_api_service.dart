import 'dart:convert';
import 'package:http/http.dart' as http;
import '../commons/app_constrant.dart';
import '../models/response/topic_vocabulary_response.dart';
import '../models/response/vocabulary_list_response.dart';
import '../utils/logger.dart';
import '../core/network/http_logging_interceptor.dart';

final _logger = MyLogger();

/// Service để gọi API liên quan đến Vocabulary và Topic
class VocabularyApiService {
  final http.Client _client;
  final String _ipApiUrl;

  VocabularyApiService({
    http.Client? client,
    String? ipApiUrl,
  })  : _client = client ?? HttpLoggingClient(
          innerClient: http.Client(),
          logger: _logger,
        ),
        _ipApiUrl = ipApiUrl ?? AppConstant.ipApiUrl;

  /// Lấy vocabulary theo topic ID
  /// 
  /// Endpoint: GET /api/topics/by-topic-id/:topicId?lang=vietnamese
  /// Returns: TopicVocabularyResponse
  Future<TopicVocabularyResponse> getVocabulariesByTopicId(
    int topicId, {
    String lang = 'vietnamese',
  }) async {
    try {
      final url = Uri.parse(
        '${AppConstant.baseUrl}/api/topics/by-topic-id/$topicId?lang=$lang',
      );

      final response = await _client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return TopicVocabularyResponse.fromJson(data);
      } else {
        // Handle error response
        throw Exception(data['message'] ?? 'Failed to load vocabularies');
      }
    } catch (e) {
      throw Exception('Network error: ${e.toString()}');
    }
  }

  /// Lấy danh sách vocabularies theo topic ID (API mới với pagination)
  /// 
  /// Endpoint: GET /api/topics/{id}/vocabularies
  /// Returns: VocabularyListResponse với pagination
  Future<VocabularyListResponse> getVocabulariesByTopic(
    int topicId, {
    int page = 1,
  }) async {
    try {
      final url = Uri.parse('${_ipApiUrl}api/topics/$topicId/vocabularies').replace(
        queryParameters: {'page': page.toString()},
      );

      _logger.i('[API] Calling: $url');
      _logger.i('[API] Topic ID: $topicId, Page: $page');

      final response = await _client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      _logger.i('[API] Status Code: ${response.statusCode}');
      _logger.d('[API] Response Body: ${response.body}');

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        _logger.i('[API] Success - Parsing response...');
        final vocabResponse = VocabularyListResponse.fromJson(data);
        _logger.i('[API] Vocabularies count: ${vocabResponse.data.data.length}');
        return vocabResponse;
      } else {
        _logger.e('[API] Error: ${response.statusCode}');
        throw Exception(
          data['message'] ?? 'Failed to load vocabularies: ${response.statusCode}',
        );
      }
    } on FormatException catch (e) {
      _logger.e('[API] JSON Parse Error: ${e.message}');
      throw Exception('Invalid JSON format: ${e.message}');
    } on http.ClientException catch (e) {
      _logger.e('[API] Network Error: ${e.message}');
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      _logger.e('[API] Unexpected Error: ${e.toString()}');
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }

  /// Dispose resources
  void dispose() {
    _client.close();
  }
}
