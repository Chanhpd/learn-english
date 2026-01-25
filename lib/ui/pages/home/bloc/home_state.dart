import 'package:equatable/equatable.dart';

import '../../../../models/streak_data.dart';

class HomeState extends Equatable {
  final bool isLoading;
  final String userName;
  final int completedLessonsToday;
  final int totalLessonsToday;
  final int completedDaysThisWeek;
  final int totalDaysThisWeek;
  final int learningTimeMinutes;
  final int goalTimeMinutes;
  final int streakDays;
  final int vocabularyCount;
  final int pronunciationLessons;
  final List<LessonProgress> recentLessons;
  final String? errorMessage;
  final StreakData streakData;

  const HomeState({
    this.isLoading = false,
    this.userName = '',
    this.completedLessonsToday = 0,
    this.totalLessonsToday = 5,
    this.completedDaysThisWeek = 0,
    this.totalDaysThisWeek = 7,
    this.learningTimeMinutes = 0,
    this.goalTimeMinutes = 210, // 3h 30p
    this.streakDays = 0,
    this.vocabularyCount = 0,
    this.pronunciationLessons = 0,
    this.recentLessons = const [],
    this.errorMessage,
    this.streakData = const StreakData(),
  });

  // Computed properties
  double get dailyProgress => totalLessonsToday > 0 
      ? completedLessonsToday / totalLessonsToday 
      : 0.0;

  double get weeklyProgress => totalDaysThisWeek > 0 
      ? completedDaysThisWeek / totalDaysThisWeek 
      : 0.0;

  double get learningTimeProgress => goalTimeMinutes > 0 
      ? learningTimeMinutes / goalTimeMinutes 
      : 0.0;

  String get learningTimeFormatted {
    final hours = learningTimeMinutes ~/ 60;
    final minutes = learningTimeMinutes % 60;
    return '${hours}h ${minutes}p';
  }

  String get goalTimeFormatted {
    final hours = goalTimeMinutes ~/ 60;
    final minutes = goalTimeMinutes % 60;
    return '${hours}h ${minutes}p';
  }

  bool get hasCompletedDailyGoal => completedLessonsToday >= totalLessonsToday;

  HomeState copyWith({
    bool? isLoading,
    String? userName,
    int? completedLessonsToday,
    int? totalLessonsToday,
    int? completedDaysThisWeek,
    int? totalDaysThisWeek,
    int? learningTimeMinutes,
    int? goalTimeMinutes,
    int? streakDays,
    int? vocabularyCount,
    int? pronunciationLessons,
    List<LessonProgress>? recentLessons,
    String? errorMessage,
    StreakData? streakData,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      userName: userName ?? this.userName,
      completedLessonsToday: completedLessonsToday ?? this.completedLessonsToday,
      totalLessonsToday: totalLessonsToday ?? this.totalLessonsToday,
      completedDaysThisWeek: completedDaysThisWeek ?? this.completedDaysThisWeek,
      totalDaysThisWeek: totalDaysThisWeek ?? this.totalDaysThisWeek,
      learningTimeMinutes: learningTimeMinutes ?? this.learningTimeMinutes,
      goalTimeMinutes: goalTimeMinutes ?? this.goalTimeMinutes,
      streakDays: streakDays ?? this.streakDays,
      vocabularyCount: vocabularyCount ?? this.vocabularyCount,
      pronunciationLessons: pronunciationLessons ?? this.pronunciationLessons,
      recentLessons: recentLessons ?? this.recentLessons,
      errorMessage: errorMessage ?? this.errorMessage,
      streakData: streakData ?? this.streakData,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        userName,
        completedLessonsToday,
        totalLessonsToday,
        completedDaysThisWeek,
        totalDaysThisWeek,
        streakData,
        learningTimeMinutes,
        goalTimeMinutes,
        streakDays,
        vocabularyCount,
        pronunciationLessons,
        recentLessons,
        errorMessage,
      ];
}

class LessonProgress extends Equatable {
  final String id;
  final String title;
  final double progress;
  final bool isCompleted;
  final String iconEmoji;

  const LessonProgress({
    required this.id,
    required this.title,
    required this.progress,
    required this.isCompleted,
    this.iconEmoji = '📚',
  });

  LessonProgress copyWith({
    String? id,
    String? title,
    double? progress,
    bool? isCompleted,
    String? iconEmoji,
  }) {
    return LessonProgress(
      id: id ?? this.id,
      title: title ?? this.title,
      progress: progress ?? this.progress,
      isCompleted: isCompleted ?? this.isCompleted,
      iconEmoji: iconEmoji ?? this.iconEmoji,
    );
  }

  @override
  List<Object?> get props => [id, title, progress, isCompleted, iconEmoji];
}