import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/streak_data.dart';
import 'package:learn_english/utils/logger.dart';
import 'storage_service.dart';

/// Service for Streak API with Bearer Token authentication
class StreakApiService {
  final String baseUrl;
  final StorageService _storageService;

  StreakApiService({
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

  /// Format date to yyyy-MM-dd
  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  /// GET /api/user/streak - Get current streak data
  Future<StreakData> getStreakData() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/user/streak'),
        headers: _getAuthHeaders(),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          final streakData = StreakData.fromJson(data['data']);

          // Save to local storage as cache
          await _storageService.saveStreakData(streakData);

          return streakData;
        } else {
          throw Exception(data['message'] ?? 'Failed to get streak data');
        }
      } else if (response.statusCode == 401) {
        throw Exception('Authentication expired. Please login again.');
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      // Fallback to local data if offline or error
      logger.e('Get streak API failed: $e. Using local storage.');
      return _storageService.getStreakData();
    }
  }

  /// POST /api/user/streak/check-in - Perform daily check-in
  Future<CheckInResponse> performCheckIn() async {
    try {
      final now = DateTime.now();
      final response = await http.post(
        Uri.parse('$baseUrl/user/streak/check-in'),
        headers: _getAuthHeaders(),
        body: jsonEncode({
          'checkInDate': _formatDate(now),
          'timestamp': now.toIso8601String(),
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          final streakData = StreakData.fromJson(data['data']);

          // Save to local storage
          await _storageService.saveStreakData(streakData);

          return CheckInResponse(
            success: true,
            message: data['message'] ?? 'Check-in successful',
            alreadyCheckedIn: data['already_checked_in'] ?? false,
            streakData: streakData,
          );
        } else {
          throw Exception(data['message'] ?? 'Check-in failed');
        }
      } else if (response.statusCode == 401) {
        throw Exception('Authentication expired. Please login again.');
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      // Fallback to local check-in if offline
      logger.e('Check-in API failed: $e. Using local storage.');
      final localStreak = _storageService.getStreakData();
      final updatedStreak = localStreak.checkIn();
      await _storageService.saveStreakData(updatedStreak);

      return CheckInResponse(
        success: true,
        message: 'Check-in saved locally (offline mode)',
        alreadyCheckedIn: localStreak.hasCheckedInToday,
        streakData: updatedStreak,
      );
    }
  }

  /// PUT /api/user/streak/sync - Sync local data with server
  Future<StreakData> syncStreakData() async {
    try {
      final localStreak = _storageService.getStreakData();

      final response = await http.put(
        Uri.parse('$baseUrl/user/streak/sync'),
        headers: _getAuthHeaders(),
        body: jsonEncode({
          'streakData': {
            'streakCount': localStreak.streakCount,
            'lastCheckInDate': localStreak.lastCheckInDate,
            'weeklyCheckIns': localStreak.weeklyCheckIns,
            'totalCheckInDays': localStreak.totalCheckInDays,
          },
          'localTimestamp': DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          final serverStreak = StreakData.fromJson(data['data']);

          // Use server data as source of truth
          await _storageService.saveStreakData(serverStreak);

          return serverStreak;
        } else {
          throw Exception(data['message'] ?? 'Sync failed');
        }
      } else if (response.statusCode == 401) {
        throw Exception('Authentication expired. Please login again.');
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      logger.e('Sync failed: $e. Keeping local data.');
      return _storageService.getStreakData();
    }
  }

  /// GET /api/user/streak/statistics - Get detailed statistics
  Future<StreakStatistics> getStatistics() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/user/streak/statistics'),
        headers: _getAuthHeaders(),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          return StreakStatistics.fromJson(data['data']);
        } else {
          throw Exception(data['message'] ?? 'Failed to get statistics');
        }
      } else if (response.statusCode == 401) {
        throw Exception('Authentication expired. Please login again.');
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      logger.e('Get statistics failed: $e');
      throw Exception('Failed to load statistics: $e');
    }
  }

  /// DELETE /api/user/streak/reset - Reset streak (for testing)
  Future<StreakData> resetStreak() async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/user/streak/reset'),
        headers: _getAuthHeaders(),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          final streakData = StreakData.fromJson(data['data']);

          // Update local storage
          await _storageService.saveStreakData(streakData);

          return streakData;
        } else {
          throw Exception(data['message'] ?? 'Reset failed');
        }
      } else if (response.statusCode == 401) {
        throw Exception('Authentication expired. Please login again.');
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      logger.e('Reset streak failed: $e');
      throw Exception('Failed to reset streak: $e');
    }
  }
}

/// Response model for check-in API
class CheckInResponse {
  final bool success;
  final String message;
  final bool alreadyCheckedIn;
  final StreakData streakData;

  CheckInResponse({
    required this.success,
    required this.message,
    required this.alreadyCheckedIn,
    required this.streakData,
  });
}

/// Statistics model with achievements
class StreakStatistics {
  final int currentStreak;
  final int longestStreak;
  final int totalCheckInDays;
  final int weeklyCheckInsCount;
  final bool canCheckInToday;
  final String? lastCheckInDate;
  final List<Achievement> achievements;

  StreakStatistics({
    required this.currentStreak,
    required this.longestStreak,
    required this.totalCheckInDays,
    required this.weeklyCheckInsCount,
    required this.canCheckInToday,
    this.lastCheckInDate,
    required this.achievements,
  });

  factory StreakStatistics.fromJson(Map<String, dynamic> json) {
    return StreakStatistics(
      currentStreak: json['current_streak'] ?? 0,
      longestStreak: json['longest_streak'] ?? 0,
      totalCheckInDays: json['total_check_in_days'] ?? 0,
      weeklyCheckInsCount: json['weekly_check_ins_count'] ?? 0,
      canCheckInToday: json['can_check_in_today'] ?? true,
      lastCheckInDate: json['last_check_in_date'],
      achievements: (json['achievements'] as List<dynamic>?)
              ?.map((e) => Achievement.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

/// Achievement model
class Achievement {
  final String name;
  final String icon;
  final String description;
  final bool unlocked;

  Achievement({
    required this.name,
    required this.icon,
    required this.description,
    required this.unlocked,
  });

  factory Achievement.fromJson(Map<String, dynamic> json) {
    return Achievement(
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
      description: json['description'] ?? '',
      unlocked: json['unlocked'] ?? false,
    );
  }
}
