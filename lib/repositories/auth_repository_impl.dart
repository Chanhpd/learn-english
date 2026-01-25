import '../models/entities/user.dart';
import '../models/request/login_request.dart';
import '../models/request/register_request.dart';
import '../service/auth_service.dart';
import '../service/storage_service.dart';
import 'auth_repository.dart';

/// Auth Repository Implementation
/// Handles authentication business logic with proper error handling
class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService;
  final StorageService _storageService;

  AuthRepositoryImpl({
    required AuthService authService,
    required StorageService storageService,
  })  : _authService = authService,
        _storageService = storageService;

  @override
  Future<User> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final request = RegisterRequest(
        name: name,
        email: email,
        password: password,
      );

      final response = await _authService.register(request);

      if (!response.success) {
        throw Exception(response.message);
      }

      if (response.user == null || response.token == null) {
        throw Exception('Invalid response from server');
      }

      // Save token and user to local storage
      await _storageService.saveToken(response.token!);
      await _storageService.saveUser(response.user!);

      return response.user!;
    } catch (e) {
      throw Exception('Registration failed: ${e.toString()}');
    }
  }

  @override
  Future<User> login({
    required String email,
    required String password,
  }) async {
    try {
      final request = LoginRequest(
        email: email,
        password: password,
      );

      final response = await _authService.login(request);

      if (!response.success) {
        throw Exception(response.message);
      }

      if (response.user == null || response.token == null) {
        throw Exception('Invalid response from server');
      }

      // Save token and user to local storage
      await _storageService.saveToken(response.token!);
      await _storageService.saveUser(response.user!);

      return response.user!;
    } catch (e) {
      throw Exception('Login failed: ${e.toString()}');
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      // First check local storage
      final cachedUser = _storageService.getUser();
      if (cachedUser != null) {
        return cachedUser;
      }

      // If no cached user, try to fetch from API
      final token = _storageService.getToken();
      if (token == null) {
        return null;
      }

      final response = await _authService.getCurrentUser(token);

      if (!response.success || response.user == null) {
        // Token might be invalid, clear storage
        await logout();
        return null;
      }

      // Update cached user
      await _storageService.saveUser(response.user!);

      return response.user;
    } catch (e) {
      // On error, return cached user if available
      return _storageService.getUser();
    }
  }

  @override
  Future<void> logout() async {
    try {
      final token = _storageService.getToken();
      if (token != null) {
        // Call API logout to invalidate token on server
        await _authService.logout(token);
      }
      // Clear local storage
      await _storageService.clearAuth();
    } catch (e) {
      // Clear local storage even if API call fails
      await _storageService.clearAuth();
      throw Exception('Logout failed: ${e.toString()}');
    }
  }

  @override
  bool isLoggedIn() {
    return _storageService.isLoggedIn();
  }

  @override
  String? getToken() {
    return _storageService.getToken();
  }
}
