import 'dart:convert';
import 'package:learn_english/commons/app_constrant.dart';
import 'package:http/http.dart' as http;

import '../models/request/login_request.dart';
import '../models/request/register_request.dart';
import '../models/response/auth_response.dart';
import '../core/network/http_logging_interceptor.dart';
import '../utils/logger.dart';

final _logger = MyLogger();

/// Auth Service - handles all authentication API calls
class AuthService {
  final http.Client _client;

  AuthService({http.Client? client})
      : _client = client ?? HttpLoggingClient(
          innerClient: http.Client(),
          logger: _logger,
        );

  /// Register new user
  /// 
  /// Endpoint: POST /api/auth/register
  /// Body: { name, email, password, password_confirmation }
  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/auth/register');
      
      final response = await _client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 201 || response.statusCode == 200) {
        return AuthResponse.fromJson(data);
      } else {
        // Handle validation errors (422)
        if (response.statusCode == 422 && data['errors'] != null) {
          final errors = data['errors'] as Map<String, dynamic>;
          final errorMessages = errors.values
              .expand((list) => list as List)
              .join(', ');
          return AuthResponse(
            success: false,
            message: errorMessages,
          );
        }
        // Handle other errors
        return AuthResponse(
          success: false,
          message: data['message'] ?? 'Registration failed',
        );
      }
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Login user
  /// 
  /// Endpoint: POST /api/auth/login
  /// Body: { email, password }
  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/auth/login');
      
      final response = await _client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return AuthResponse.fromJson(data);
      } else {
        // Handle validation errors (422)
        if (response.statusCode == 422 && data['errors'] != null) {
          final errors = data['errors'] as Map<String, dynamic>;
          final errorMessages = errors.values
              .expand((list) => list as List)
              .join(', ');
          return AuthResponse(
            success: false,
            message: errorMessages,
          );
        }
        // Handle invalid credentials (401)
        return AuthResponse(
          success: false,
          message: data['message'] ?? 'Login failed',
        );
      }
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Logout user
  /// 
  /// Endpoint: POST /api/auth/logout
  /// Headers: Authorization: Bearer token
  Future<AuthResponse> logout(String token) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/auth/logout');
      
      final response = await _client.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return AuthResponse(
          success: data['success'] ?? true,
          message: data['message'] ?? 'Logout successful',
        );
      } else {
        return AuthResponse(
          success: false,
          message: data['message'] ?? 'Logout failed',
        );
      }
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Get current user (protected route)
  /// 
  /// Endpoint: GET /api/auth/me
  /// Headers: Authorization: Bearer token
  Future<AuthResponse> getCurrentUser(String token) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/auth/me');
      
      final response = await _client.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return AuthResponse.fromJson(data);
      } else {
        return AuthResponse(
          success: false,
          message: data['message'] ?? 'Failed to get user data',
        );
      }
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Dispose resources
  void dispose() {
    _client.close();
  }
}
