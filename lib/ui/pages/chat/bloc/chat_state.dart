
import '../../../../models/entities/chat_message.dart';

/// Base state for Chat
abstract class ChatState {
  const ChatState();
}

/// Initial state
class ChatInitial extends ChatState {
  const ChatInitial();
}

/// Loading state - sending message
class ChatSending extends ChatState {
  const ChatSending();
}

/// Success state - message sent and bot replied
class ChatSuccess extends ChatState {
  final List<ChatMessage> messages;
  final String lastBotReply;

  const ChatSuccess({
    required this.messages,
    required this.lastBotReply,
  });
}

/// Error state
class ChatError extends ChatState {
  final String message;

  const ChatError(this.message);
}

/// Loading chat history
class ChatHistoryLoading extends ChatState {
  const ChatHistoryLoading();
}

/// Chat history loaded
class ChatHistoryLoaded extends ChatState {
  final List<ChatMessage> history;
  final int currentPage;
  final int totalMessages;
  final bool hasMore;

  const ChatHistoryLoaded({
    required this.history,
    required this.currentPage,
    required this.totalMessages,
    required this.hasMore,
  });
}

/// Loading more history
class ChatHistoryLoadingMore extends ChatState {
  final List<ChatMessage> currentHistory;
  final int currentPage;

  const ChatHistoryLoadingMore({
    required this.currentHistory,
    required this.currentPage,
  });
}

/// Deleting chat history
class ChatDeleting extends ChatState {
  const ChatDeleting();
}

/// Chat deleted successfully
class ChatDeleted extends ChatState {
  final String message;

  const ChatDeleted(this.message);
}
