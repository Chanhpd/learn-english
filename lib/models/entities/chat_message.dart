/// Chat message entity - represents a single chat message
class ChatMessage {
  final int? id;
  final int? userId;
  final String message;
  final String response;
  final String? language;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool isUser; // true = user message, false = bot response

  const ChatMessage({
    this.id,
    this.userId,
    required this.message,
    required this.response,
    this.language,
    this.createdAt,
    this.updatedAt,
    this.isUser = true,
  });

  /// Create ChatMessage from JSON (API response format)
  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'],
      userId: json['user_id'],
      message: json['message'] ?? '',
      response: json['response'] ?? '',
      language: json['language'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      isUser: true,
    );
  }

  /// Convert ChatMessage to JSON
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      'message': message,
      'response': response,
      if (language != null) 'language': language,
      if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updated_at': updatedAt!.toIso8601String(),
    };
  }

  /// Copy with method
  ChatMessage copyWith({
    int? id,
    int? userId,
    String? message,
    String? response,
    String? language,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isUser,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      message: message ?? this.message,
      response: response ?? this.response,
      language: language ?? this.language,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isUser: isUser ?? this.isUser,
    );
  }

  @override
  String toString() {
    return 'ChatMessage(id: $id, userId: $userId, message: $message, response: $response, language: $language, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ChatMessage &&
        other.id == id &&
        other.userId == userId &&
        other.message == message &&
        other.response == response &&
        other.language == language;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        userId.hashCode ^
        message.hashCode ^
        response.hashCode ^
        language.hashCode;
  }
}
