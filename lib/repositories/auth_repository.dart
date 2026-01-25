import '../models/entities/user.dart';

/// Auth Repository Interface
/// Defines contract for authentication operations
abstract class AuthRepository {
  /// Register new user
  /// Returns User if successful, throws Exception on error
  Future<User> register({
    required String name,
    required String email,
    required String password,
  });

  /// Login user
  /// Returns User if successful, throws Exception on error
  Future<User> login({
    required String email,
    required String password,
  });

  /// Get current logged in user
  /// Returns User if logged in, null otherwise
  Future<User?> getCurrentUser();

  /// Logout user
  /// Clears all authentication data
  Future<void> logout();

  /// Check if user is logged in
  bool isLoggedIn();

  /// Get stored token
  String? getToken();
}
