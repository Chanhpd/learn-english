import '../entities/chat_message.dart';

/// Pagination metadata
class Pagination {
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  const Pagination({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      perPage: json['per_page'] ?? 50,
      total: json['total'] ?? 0,
    );
  }

  bool get hasNextPage => currentPage < lastPage;
  bool get hasPreviousPage => currentPage > 1;
}

/// Response model for chat history API
class ChatHistoryResponse {
  final String status;
  final List<ChatMessage> data;
  final Pagination? pagination;
  final String? message;

  const ChatHistoryResponse({
    required this.status,
    required this.data,
    this.pagination,
    this.message,
  });

  /// Create ChatHistoryResponse from JSON
  factory ChatHistoryResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> dataList = json['data'] ?? [];
    final List<ChatMessage> messages = dataList
        .map((item) => ChatMessage.fromJson(item as Map<String, dynamic>))
        .toList();

    return ChatHistoryResponse(
      status: json['status'] ?? 'error',
      data: messages,
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'])
          : null,
      message: json['message'],
    );
  }

  /// Check if response was successful
  bool get isSuccess => status == 'success';

  @override
  String toString() {
    return 'ChatHistoryResponse(status: $status, messages: ${data.length}, pagination: $pagination)';
  }
}
