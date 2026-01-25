import 'dart:convert';
import 'package:http/http.dart' as http;
import '../commons/app_constrant.dart';
import '../models/request/chat_request.dart';
import '../models/response/chat_response.dart';
import '../models/response/chat_history_response.dart';
import '../utils/logger.dart';
import '../core/network/http_logging_interceptor.dart';

final _logger = MyLogger();

/// Service to call Chat API
class ChatApiService {
  final http.Client _client;
  final String _baseUrl;

  ChatApiService({
    http.Client? client,
    String? baseUrl,
  })  : _client = client ?? HttpLoggingClient(
          innerClient: http.Client(),
          logger: _logger,
        ),
        _baseUrl = baseUrl ?? AppConstant.ipApiUrl;

  /// Send a message to the chat bot (Public - No authentication required)
  /// 
  /// Endpoint: POST /api/chat
  /// Returns: ChatResponse with bot reply
  Future<ChatResponse> sendMessage({
    required String message,
    String? token,
  }) async {
    try {
      final url = Uri.parse('${_baseUrl}api/chat');
      final request = ChatRequest(message: message);

      _logger.i('[Chat API] Sending message to: $url');
      _logger.d('[Chat API] Message: $message');

      final headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

      // Add token if available (for saving history)
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
        _logger.d('[Chat API] Using authenticated mode (will save history)');
      } else {
        _logger.d('[Chat API] Using public mode (no history)');
      }

      final response = await _client.post(
        url,
        headers: headers,
        body: jsonEncode(request.toJson()),
      );

      _logger.i('[Chat API] Status Code: ${response.statusCode}');
      _logger.d('[Chat API] Response Body: ${response.body}');

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        _logger.i('[Chat API] Success - Bot replied');
        return ChatResponse.fromJson(data);
      } else {
        _logger.e('[Chat API] Error: ${response.statusCode}');
        throw Exception(
          data['message'] ?? 'Unable to connect to AI tutor',
        );
      }
    } on FormatException catch (e) {
      _logger.e('[Chat API] JSON Parse Error: ${e.message}');
      throw Exception('Invalid response format: ${e.message}');
    } on http.ClientException catch (e) {
      _logger.e('[Chat API] Network Error: ${e.message}');
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      _logger.e('[Chat API] Unexpected Error: ${e.toString()}');
      throw Exception('Unable to connect to AI tutor: ${e.toString()}');
    }
  }

  /// Get chat history (Protected - Requires authentication)
  /// 
  /// Endpoint: GET /api/chat/history
  /// Returns: ChatHistoryResponse with pagination
  Future<ChatHistoryResponse> getChatHistory({
    required String token,
    int page = 1,
    int limit = 50,
  }) async {
    try {
      final url = Uri.parse('${_baseUrl}api/chat/history').replace(
        queryParameters: {
          'page': page.toString(),
          'limit': limit.toString(),
        },
      );

      _logger.i('[Chat API] Getting chat history from: $url');
      _logger.d('[Chat API] Page: $page, Limit: $limit');

      final response = await _client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      _logger.i('[Chat API] Status Code: ${response.statusCode}');
      _logger.d('[Chat API] Response Body: ${response.body}');

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        _logger.i('[Chat API] Success - Retrieved chat history');
        return ChatHistoryResponse.fromJson(data);
      } else {
        _logger.e('[Chat API] Error: ${response.statusCode}');
        throw Exception(
          data['message'] ?? 'Failed to load chat history',
        );
      }
    } on FormatException catch (e) {
      _logger.e('[Chat API] JSON Parse Error: ${e.message}');
      throw Exception('Invalid response format: ${e.message}');
    } on http.ClientException catch (e) {
      _logger.e('[Chat API] Network Error: ${e.message}');
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      _logger.e('[Chat API] Unexpected Error: ${e.toString()}');
      throw Exception('Failed to load chat history: ${e.toString()}');
    }
  }

  /// Delete a specific chat history (Protected - Requires authentication)
  /// 
  /// Endpoint: DELETE /api/chat/history/{id}
  /// Returns: Success message
  Future<void> deleteChatHistory({
    required String token,
    required int chatId,
  }) async {
    try {
      final url = Uri.parse('${_baseUrl}api/chat/history/$chatId');

      _logger.i('[Chat API] Deleting chat history: $url');
      _logger.d('[Chat API] Chat ID: $chatId');

      final response = await _client.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      _logger.i('[Chat API] Status Code: ${response.statusCode}');
      _logger.d('[Chat API] Response Body: ${response.body}');

      if (response.statusCode == 200) {
        _logger.i('[Chat API] Success - Chat history deleted');
        return;
      } else {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        _logger.e('[Chat API] Error: ${response.statusCode}');
        throw Exception(
          data['message'] ?? 'Failed to delete chat history',
        );
      }
    } on FormatException catch (e) {
      _logger.e('[Chat API] JSON Parse Error: ${e.message}');
      throw Exception('Invalid response format: ${e.message}');
    } on http.ClientException catch (e) {
      _logger.e('[Chat API] Network Error: ${e.message}');
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      _logger.e('[Chat API] Unexpected Error: ${e.toString()}');
      throw Exception('Failed to delete chat history: ${e.toString()}');
    }
  }

  /// Clear all chat history (Protected - Requires authentication)
  /// 
  /// Endpoint: DELETE /api/chat/history
  /// Returns: Success message with count
  Future<String> clearAllChatHistory({
    required String token,
  }) async {
    try {
      final url = Uri.parse('${_baseUrl}api/chat/history');

      _logger.i('[Chat API] Clearing all chat history: $url');

      final response = await _client.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      _logger.i('[Chat API] Status Code: ${response.statusCode}');
      _logger.d('[Chat API] Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final message = data['message'] ?? 'All chat history cleared';
        _logger.i('[Chat API] Success - $message');
        return message;
      } else {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        _logger.e('[Chat API] Error: ${response.statusCode}');
        throw Exception(
          data['message'] ?? 'Failed to clear chat history',
        );
      }
    } on FormatException catch (e) {
      _logger.e('[Chat API] JSON Parse Error: ${e.message}');
      throw Exception('Invalid response format: ${e.message}');
    } on http.ClientException catch (e) {
      _logger.e('[Chat API] Network Error: ${e.message}');
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      _logger.e('[Chat API] Unexpected Error: ${e.toString()}');
      throw Exception('Failed to clear chat history: ${e.toString()}');
    }
  }

  /// Dispose resources
  void dispose() {
    _client.close();
  }
}
