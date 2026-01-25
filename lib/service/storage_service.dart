import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/entities/user.dart';
import '../models/streak_data.dart';

/// Storage Service - handles local data persistence
class StorageService {
  static const String _keyToken = 'auth_token';
  static const String _keyUser = 'auth_user';

  final SharedPreferences _prefs;

  StorageService(this._prefs);

  /// Save authentication token
  Future<bool> saveToken(String token) async {
    try {
      return await _prefs.setString(_keyToken, token);
    } catch (e) {
      return false;
    }
  }

  /// Get authentication token
  String? getToken() {
    try {
      return _prefs.getString(_keyToken);
    } catch (e) {
      return null;
    }
  }

  /// Remove authentication token
  Future<bool> removeToken() async {
    try {
      return await _prefs.remove(_keyToken);
    } catch (e) {
      return false;
    }
  }

  /// Save user data
  Future<bool> saveUser(User user) async {
    try {
      final userJson = jsonEncode(user.toJson());
      return await _prefs.setString(_keyUser, userJson);
    } catch (e) {
      return false;
    }
  }

  /// Get user data
  User? getUser() {
    try {
      final userJson = _prefs.getString(_keyUser);
      if (userJson == null) return null;
      
      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      return User.fromJson(userMap);
    } catch (e) {
      return null;
    }
  }

  /// Remove user data
  Future<bool> removeUser() async {
    try {
      return await _prefs.remove(_keyUser);
    } catch (e) {
      return false;
    }
  }

  /// Clear all auth data
  Future<bool> clearAuth() async {
    try {
      await removeToken();
      await removeUser();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Check if user is logged in
  bool isLoggedIn() {
    return getToken() != null && getUser() != null;
  }

  // Remember Me functionality
  static const String _keyRememberMe = 'remember_me';
  static const String _keySavedEmail = 'saved_email';
  static const String _keySavedPassword = 'saved_password';

  /// Save remember me preference
  Future<bool> saveRememberMe(bool remember) async {
    try {
      return await _prefs.setBool(_keyRememberMe, remember);
    } catch (e) {
      return false;
    }
  }

  /// Get remember me preference
  bool getRememberMe() {
    try {
      return _prefs.getBool(_keyRememberMe) ?? false;
    } catch (e) {
      return false;
    }
  }

  /// Save email for remember me
  Future<bool> saveEmail(String email) async {
    try {
      return await _prefs.setString(_keySavedEmail, email);
    } catch (e) {
      return false;
    }
  }

  /// Get saved email
  String? getSavedEmail() {
    try {
      return _prefs.getString(_keySavedEmail);
    } catch (e) {
      return null;
    }
  }

  /// Save password for remember me
  Future<bool> savePassword(String password) async {
    try {
      return await _prefs.setString(_keySavedPassword, password);
    } catch (e) {
      return false;
    }
  }

  /// Get saved password
  String? getSavedPassword() {
    try {
      return _prefs.getString(_keySavedPassword);
    } catch (e) {
      return null;
    }
  }

  /// Clear remember me data
  Future<bool> clearRememberMe() async {
    try {
      await _prefs.remove(_keyRememberMe);
      await _prefs.remove(_keySavedEmail);
      await _prefs.remove(_keySavedPassword);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Streak functionality
  static const String _keyStreakData = 'streak_data';

  /// Save streak data
  Future<bool> saveStreakData(StreakData streakData) async {
    try {
      final jsonString = jsonEncode(streakData.toJson());
      return await _prefs.setString(_keyStreakData, jsonString);
    } catch (e) {
      return false;
    }
  }

  /// Get streak data
  StreakData getStreakData() {
    try {
      final jsonString = _prefs.getString(_keyStreakData);
      if (jsonString == null) return const StreakData();
      
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      return StreakData.fromJson(jsonMap);
    } catch (e) {
      return const StreakData();
    }
  }

  /// Perform daily check-in and return updated streak data
  Future<StreakData> performCheckIn() async {
    final currentStreak = getStreakData();
    final updatedStreak = currentStreak.checkIn();
    
    if (updatedStreak != currentStreak) {
      await saveStreakData(updatedStreak);
    }
    
    return updatedStreak;
  }
}
