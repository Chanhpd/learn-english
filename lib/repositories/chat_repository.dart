import '../models/response/chat_history_response.dart';

/// Chat Repository Interface
/// Defines contract for chat operations
abstract class ChatRepository {
  /// Send a message to the chat bot
  /// Returns bot's reply as a string
  /// 
  /// If user is logged in, pass token to save history
  /// If no token provided, chat will work but history won't be saved
  Future<String> sendMessage({
    required String message,
    String? token,
  });

  /// Get chat history (requires authentication)
  /// Returns list of ChatMessage with pagination
  Future<ChatHistoryResponse> getChatHistory({
    required String token,
    int page = 1,
    int limit = 50,
  });

  /// Delete a specific chat history (requires authentication)
  Future<void> deleteChatHistory({
    required String token,
    required int chatId,
  });

  /// Clear all chat history (requires authentication)
  /// Returns success message with deleted count
  Future<String> clearAllChatHistory({
    required String token,
  });
}
