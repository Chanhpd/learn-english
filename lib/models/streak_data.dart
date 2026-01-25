import 'package:equatable/equatable.dart';

/// Model representing user's streak data
class StreakData extends Equatable {
  /// Current streak count (consecutive days)
  final int streakCount;
  
  /// Last check-in date (ISO 8601 format: yyyy-MM-dd)
  final String? lastCheckInDate;
  
  /// List of check-in dates for current week (Monday to Sunday)
  /// Each item is a date string in format yyyy-MM-dd, or null if not checked in
  final List<String?> weeklyCheckIns;
  
  /// Total check-in days all time
  final int totalCheckInDays;

  const StreakData({
    this.streakCount = 0,
    this.lastCheckInDate,
    this.weeklyCheckIns = const [null, null, null, null, null, null, null],
    this.totalCheckInDays = 0,
  });

  /// Check if user has checked in today
  bool get hasCheckedInToday {
    if (lastCheckInDate == null) return false;
    final today = _formatDate(DateTime.now());
    return lastCheckInDate == today;
  }

  /// Get the current day of week index (0 = Monday, 6 = Sunday)
  static int get currentDayOfWeekIndex {
    final now = DateTime.now();
    // DateTime.weekday: Monday = 1, Sunday = 7
    return now.weekday - 1;
  }

  /// Format DateTime to yyyy-MM-dd string
  static String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  /// Get start of current week (Monday)
  static DateTime _getStartOfWeek(DateTime date) {
    final daysFromMonday = date.weekday - 1;
    return DateTime(date.year, date.month, date.day - daysFromMonday);
  }

  /// Create a new StreakData after check-in
  StreakData checkIn() {
    final now = DateTime.now();
    final today = _formatDate(now);
    
    // Already checked in today
    if (lastCheckInDate == today) {
      return this;
    }

    // Calculate new streak
    int newStreak = streakCount;
    if (lastCheckInDate != null) {
      final lastDate = DateTime.parse(lastCheckInDate!);
      final daysDiff = now.difference(lastDate).inDays;
      
      if (daysDiff == 1) {
        // Consecutive day - increase streak
        newStreak = streakCount + 1;
      } else if (daysDiff > 1) {
        // Streak broken - reset to 1
        newStreak = 1;
      }
    } else {
      // First check-in
      newStreak = 1;
    }

    // Update weekly check-ins
    final newWeeklyCheckIns = _updateWeeklyCheckIns(now, today);

    return StreakData(
      streakCount: newStreak,
      lastCheckInDate: today,
      weeklyCheckIns: newWeeklyCheckIns,
      totalCheckInDays: totalCheckInDays + 1,
    );
  }

  /// Update weekly check-ins list based on current date
  List<String?> _updateWeeklyCheckIns(DateTime now, String today) {
    final startOfWeek = _getStartOfWeek(now);
    final startOfLastCheckInWeek = lastCheckInDate != null 
        ? _getStartOfWeek(DateTime.parse(lastCheckInDate!))
        : null;

    // Check if we're in a new week
    final isNewWeek = startOfLastCheckInWeek == null ||
        startOfWeek.isAfter(startOfLastCheckInWeek);

    List<String?> newWeeklyCheckIns;
    if (isNewWeek) {
      // Reset weekly check-ins for new week
      newWeeklyCheckIns = List.filled(7, null);
    } else {
      // Keep existing check-ins
      newWeeklyCheckIns = List<String?>.from(weeklyCheckIns);
    }

    // Mark today as checked in
    final todayIndex = currentDayOfWeekIndex;
    newWeeklyCheckIns[todayIndex] = today;

    return newWeeklyCheckIns;
  }

  /// Convert to JSON for storage (local format)
  Map<String, dynamic> toJson() {
    return {
      'streakCount': streakCount,
      'lastCheckInDate': lastCheckInDate,
      'weeklyCheckIns': weeklyCheckIns,
      'totalCheckInDays': totalCheckInDays,
    };
  }

  /// Create from JSON - supports both API format (snake_case) and local format (camelCase)
  factory StreakData.fromJson(Map<String, dynamic> json) {
    // Support API format (snake_case)
    if (json.containsKey('streak_count')) {
      return StreakData(
        streakCount: json['streak_count'] as int? ?? 0,
        lastCheckInDate: json['last_check_in_date'] as String?,
        weeklyCheckIns: (json['weekly_check_ins'] as List<dynamic>?)
                ?.map((e) => e as String?)
                .toList() ??
            const [null, null, null, null, null, null, null],
        totalCheckInDays: json['total_check_in_days'] as int? ?? 0,
      );
    }
    
    // Support local format (camelCase)
    return StreakData(
      streakCount: json['streakCount'] as int? ?? 0,
      lastCheckInDate: json['lastCheckInDate'] as String?,
      weeklyCheckIns: (json['weeklyCheckIns'] as List<dynamic>?)
              ?.map((e) => e as String?)
              .toList() ??
          const [null, null, null, null, null, null, null],
      totalCheckInDays: json['totalCheckInDays'] as int? ?? 0,
    );
  }

  StreakData copyWith({
    int? streakCount,
    String? lastCheckInDate,
    List<String?>? weeklyCheckIns,
    int? totalCheckInDays,
  }) {
    return StreakData(
      streakCount: streakCount ?? this.streakCount,
      lastCheckInDate: lastCheckInDate ?? this.lastCheckInDate,
      weeklyCheckIns: weeklyCheckIns ?? this.weeklyCheckIns,
      totalCheckInDays: totalCheckInDays ?? this.totalCheckInDays,
    );
  }

  @override
  List<Object?> get props => [
        streakCount,
        lastCheckInDate,
        weeklyCheckIns,
        totalCheckInDays,
      ];
}
