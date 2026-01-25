import '../entities/user.dart';

/// Auth response from API
class AuthResponse {
  final bool success;
  final String message;
  final String? token;
  final User? user;

  const AuthResponse({
    required this.success,
    required this.message,
    this.token,
    this.user,
  });

  /// Create AuthResponse from JSON
  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;

    return AuthResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      token: data?['token'] as String?,
      user: data?['user'] != null ? User.fromJson(data!['user']) : null,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': {
        'token': token,
        'user': user?.toJson(),
      },
    };
  }

  @override
  String toString() {
    return 'AuthResponse(success: $success, message: $message, token: ${token != null ? "***" : null}, user: $user)';
  }
}
