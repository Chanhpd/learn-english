import 'dart:convert';
import 'package:http/http.dart' as http;

import 'storage_service.dart';

/// Service for Password Management APIs
class PasswordService {
  final String baseUrl;
  final StorageService _storageService;

  PasswordService({
    required this.baseUrl,
    required StorageService storageService,
  }) : _storageService = storageService;

  /// Get authorization headers with Bearer token
  Map<String, String> _getAuthHeaders() {
    final token = _storageService.getToken();
    if (token == null) {
      throw Exception('No authentication token found. Please login.');
    }

    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  /// POST /auth/forgot-password - Request password reset
  Future<ForgotPasswordResponse> forgotPassword(String email) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/forgot-password'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'email': email}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return ForgotPasswordResponse(
          success: data['success'] ?? false,
          message: data['message'] ?? 'Reset link sent to your email',
          token: data['data']?['token'], // For testing only
        );
      } else if (response.statusCode == 422) {
        // Validation error
        final errors = data['errors'] as Map<String, dynamic>?;
        final emailErrors = errors?['email'] as List<dynamic>?;
        final errorMessage = emailErrors?.first ?? data['message'] ?? 'Invalid email';
        throw Exception(errorMessage);
      } else {
        throw Exception(data['message'] ?? 'Failed to send reset link');
      }
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Network error: $e');
    }
  }

  /// POST /auth/reset-password - Reset password with token
  Future<ResetPasswordResponse> resetPassword({
    required String email,
    required String token,
    required String newPassword,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/reset-password'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'token': token,
          'password': newPassword,
          'password_confirmation': newPassword,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return ResetPasswordResponse(
          success: data['success'] ?? false,
          message: data['message'] ?? 'Password has been reset successfully',
        );
      } else if (response.statusCode == 400) {
        // Invalid or expired token
        throw Exception(data['message'] ?? 'Invalid or expired reset token');
      } else if (response.statusCode == 422) {
        // Validation error
        final errors = data['errors'] as Map<String, dynamic>?;
        if (errors != null) {
          final errorMessages = errors.values
              .expand((e) => e as List)
              .map((e) => e.toString())
              .join('\n');
          throw Exception(errorMessages);
        }
        throw Exception(data['message'] ?? 'Validation error');
      } else {
        throw Exception(data['message'] ?? 'Failed to reset password');
      }
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Network error: $e');
    }
  }

  /// POST /auth/change-password - Change password (requires authentication)
  Future<ChangePasswordResponse> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/change-password'),
        headers: _getAuthHeaders(),
        body: jsonEncode({
          'current_password': currentPassword,
          'new_password': newPassword,
          'new_password_confirmation': newPassword,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return ChangePasswordResponse(
          success: data['success'] ?? false,
          message: data['message'] ?? 'Password changed successfully',
        );
      } else if (response.statusCode == 400) {
        // Current password incorrect
        throw Exception(data['message'] ?? 'Current password is incorrect');
      } else if (response.statusCode == 401) {
        // Unauthorized - token expired
        throw Exception('Session expired. Please login again.');
      } else if (response.statusCode == 422) {
        // Validation error
        final errors = data['errors'] as Map<String, dynamic>?;
        if (errors != null) {
          final errorMessages = errors.values
              .expand((e) => e as List)
              .map((e) => e.toString())
              .join('\n');
          throw Exception(errorMessages);
        }
        throw Exception(data['message'] ?? 'Validation error');
      } else {
        throw Exception(data['message'] ?? 'Failed to change password');
      }
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Network error: $e');
    }
  }
}

/// Response model for forgot password
class ForgotPasswordResponse {
  final bool success;
  final String message;
  final String? token; // Only in testing mode

  ForgotPasswordResponse({
    required this.success,
    required this.message,
    this.token,
  });
}

/// Response model for reset password
class ResetPasswordResponse {
  final bool success;
  final String message;

  ResetPasswordResponse({
    required this.success,
    required this.message,
  });
}

/// Response model for change password
class ChangePasswordResponse {
  final bool success;
  final String message;

  ChangePasswordResponse({
    required this.success,
    required this.message,
  });
}
