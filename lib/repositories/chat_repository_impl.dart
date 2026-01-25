import '../models/response/chat_history_response.dart';
import '../service/chat_api_service.dart';
import 'chat_repository.dart';

/// Chat Repository Implementation
/// Handles chat business logic with proper error handling
class ChatRepositoryImpl implements ChatRepository {
  final ChatApiService _chatApiService;

  ChatRepositoryImpl({
    required ChatApiService chatApiService,
  }) : _chatApiService = chatApiService;

  @override
  Future<String> sendMessage({
    required String message,
    String? token,
  }) async {
    try {
      if (message.trim().isEmpty) {
        throw Exception('Message cannot be empty');
      }

      final response = await _chatApiService.sendMessage(
        message: message,
        token: token,
      );

      if (!response.isSuccess || response.botReply == null) {
        throw Exception(response.message ?? 'Failed to get response from bot');
      }

      return response.botReply!;
    } catch (e) {
      throw Exception('Failed to send message: ${e.toString()}');
    }
  }

  @override
  Future<ChatHistoryResponse> getChatHistory({
    required String token,
    int page = 1,
    int limit = 50,
  }) async {
    try {
      if (token.trim().isEmpty) {
        throw Exception('Authentication token is required');
      }

      final response = await _chatApiService.getChatHistory(
        token: token,
        page: page,
        limit: limit,
      );

      if (!response.isSuccess) {
        throw Exception(response.message ?? 'Failed to load chat history');
      }

      return response;
    } catch (e) {
      throw Exception('Failed to get chat history: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteChatHistory({
    required String token,
    required int chatId,
  }) async {
    try {
      if (token.trim().isEmpty) {
        throw Exception('Authentication token is required');
      }

      await _chatApiService.deleteChatHistory(
        token: token,
        chatId: chatId,
      );
    } catch (e) {
      throw Exception('Failed to delete chat history: ${e.toString()}');
    }
  }

  @override
  Future<String> clearAllChatHistory({
    required String token,
  }) async {
    try {
      if (token.trim().isEmpty) {
        throw Exception('Authentication token is required');
      }

      final message = await _chatApiService.clearAllChatHistory(
        token: token,
      );

      return message;
    } catch (e) {
      throw Exception('Failed to clear chat history: ${e.toString()}');
    }
  }
}
