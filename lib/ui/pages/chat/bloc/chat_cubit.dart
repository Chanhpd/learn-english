import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../models/entities/chat_message.dart';
import '../../../../repositories/chat_repository.dart';
import 'chat_state.dart';

/// Cubit to manage chat with AI bot
/// Supports: sending messages, loading history, deleting history
class ChatCubit extends Cubit<ChatState> {
  final ChatRepository _repository;
  final String? _token;

  // Local messages for current conversation
  final List<ChatMessage> _localMessages = [];

  // Cache for pagination
  int _currentPage = 1;
  static const int _perPage = 50;

  ChatCubit({
    required ChatRepository repository,
    String? token,
  })  : _repository = repository,
        _token = token,
        super(const ChatInitial());

  /// Send a message to the chat bot
  /// If user is logged in (token available), history will be saved
  Future<void> sendMessage(String message) async {
    if (message.trim().isEmpty) {
      emit(const ChatError('Message cannot be empty'));
      return;
    }

    try {
      emit(const ChatSending());

      // Add user message to local list
      final userMessage = ChatMessage(
        message: message,
        response: '',
        isUser: true,
        createdAt: DateTime.now(),
      );
      _localMessages.add(userMessage);

      // Call API
      final botReply = await _repository.sendMessage(
        message: message,
        token: _token,
      );

      // Add bot response to local list
      final botMessage = ChatMessage(
        message: message,
        response: botReply,
        isUser: false,
        createdAt: DateTime.now(),
      );
      _localMessages.add(botMessage);

      emit(ChatSuccess(
        messages: List.from(_localMessages),
        lastBotReply: botReply,
      ));
    } catch (e) {
      emit(ChatError('Failed to send message: ${e.toString()}'));
      
      // Remove the failed user message
      if (_localMessages.isNotEmpty) {
        _localMessages.removeLast();
      }
    }
  }

  /// Load chat history from server (requires authentication)
  Future<void> loadChatHistory() async {
    if (_token == null) {
      emit(const ChatError('Please login to view chat history'));
      return;
    }

    try {
      emit(const ChatHistoryLoading());

      _currentPage = 1;

      final response = await _repository.getChatHistory(
        token: _token,
        page: _currentPage,
        limit: _perPage,
      );

      final hasMore = response.pagination?.hasNextPage ?? false;
      final total = response.pagination?.total ?? response.data.length;

      emit(ChatHistoryLoaded(
        history: response.data,
        currentPage: _currentPage,
        totalMessages: total,
        hasMore: hasMore,
      ));
    } catch (e) {
      emit(ChatError('Failed to load chat history: ${e.toString()}'));
    }
  }

  /// Load more chat history (pagination)
  Future<void> loadMoreHistory() async {
    final currentState = state;
    if (currentState is! ChatHistoryLoaded || !currentState.hasMore) {
      return;
    }

    if (_token == null) {
      emit(const ChatError('Authentication required'));
      return;
    }

    try {
      emit(ChatHistoryLoadingMore(
        currentHistory: currentState.history,
        currentPage: _currentPage,
      ));

      _currentPage++;

      final response = await _repository.getChatHistory(
        token: _token,
        page: _currentPage,
        limit: _perPage,
      );

      // Merge with current history
      final allHistory = [...currentState.history, ...response.data];
      final hasMore = response.pagination?.hasNextPage ?? false;
      final total = response.pagination?.total ?? allHistory.length;

      emit(ChatHistoryLoaded(
        history: allHistory,
        currentPage: _currentPage,
        totalMessages: total,
        hasMore: hasMore,
      ));
    } catch (e) {
      // Rollback page number
      _currentPage--;
      emit(ChatError('Failed to load more history: ${e.toString()}'));
      
      // Restore previous state
      emit(currentState);
    }
  }

  /// Delete a specific chat history
  Future<void> deleteChatHistory(int chatId) async {
    if (_token == null) {
      emit(const ChatError('Authentication required'));
      return;
    }

    try {
      emit(const ChatDeleting());

      await _repository.deleteChatHistory(
        token: _token,
        chatId: chatId,
      );

      emit(const ChatDeleted('Chat history deleted successfully'));

      // Reload history after deletion
      await loadChatHistory();
    } catch (e) {
      emit(ChatError('Failed to delete chat history: ${e.toString()}'));
    }
  }

  /// Clear all chat history
  Future<void> clearAllHistory() async {
    if (_token == null) {
      emit(const ChatError('Authentication required'));
      return;
    }

    try {
      emit(const ChatDeleting());

      final message = await _repository.clearAllChatHistory(
        token: _token,
      );

      emit(ChatDeleted(message));

      // Emit empty history
      emit(const ChatHistoryLoaded(
        history: [],
        currentPage: 1,
        totalMessages: 0,
        hasMore: false,
      ));
    } catch (e) {
      emit(ChatError('Failed to clear chat history: ${e.toString()}'));
    }
  }

  /// Refresh history - reload first page
  Future<void> refreshHistory() async {
    await loadChatHistory();
  }

  /// Clear local conversation
  void clearLocalConversation() {
    _localMessages.clear();
    emit(const ChatInitial());
  }

  /// Get local messages (for current session)
  List<ChatMessage> get localMessages => List.unmodifiable(_localMessages);
}
