/// Request model for chat API
class ChatRequest {
  final String message;

  const ChatRequest({
    required this.message,
  });

  /// Convert to JSON for API request
  Map<String, dynamic> toJson() {
    return {
      'message': message,
    };
  }

  @override
  String toString() {
    return 'ChatRequest(message: $message)';
  }
}
