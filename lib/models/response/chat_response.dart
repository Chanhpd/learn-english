/// Response model for chat API
class ChatResponse {
  final String status;
  final String? botReply;
  final String? message;

  const ChatResponse({
    required this.status,
    this.botReply,
    this.message,
  });

  /// Create ChatResponse from JSON
  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    return ChatResponse(
      status: json['status'] ?? 'error',
      botReply: json['bot_reply'],
      message: json['message'],
    );
  }

  /// Check if response was successful
  bool get isSuccess => status == 'success';

  @override
  String toString() {
    return 'ChatResponse(status: $status, botReply: $botReply, message: $message)';
  }
}
