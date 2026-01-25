import 'package:equatable/equatable.dart';

class LearningState extends Equatable {
  final bool isLoading;
  final List<SkillModule> skillModules;
  final UserProgress userProgress;
  final String? errorMessage;

  const LearningState({
    this.isLoading = false,
    this.skillModules = const [],
    this.userProgress = const UserProgress(),
    this.errorMessage,
  });

  LearningState copyWith({
    bool? isLoading,
    List<SkillModule>? skillModules,
    UserProgress? userProgress,
    String? errorMessage,
  }) {
    return LearningState(
      isLoading: isLoading ?? this.isLoading,
      skillModules: skillModules ?? this.skillModules,
      userProgress: userProgress ?? this.userProgress,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [isLoading, skillModules, userProgress, errorMessage];
}

class SkillModule extends Equatable {
  final String id;
  final String name;
  final String description;
  final String iconEmoji;
  final SkillType skillType;
  final int totalLessons;
  final int completedLessons;
  final bool isLocked;
  final List<String> keyFeatures;

  const SkillModule({
    required this.id,
    required this.name,
    required this.description,
    required this.iconEmoji,
    required this.skillType,
    required this.totalLessons,
    this.completedLessons = 0,
    this.isLocked = false,
    this.keyFeatures = const [],
  });

  double get progress => totalLessons > 0 ? completedLessons / totalLessons : 0.0;
  bool get isCompleted => completedLessons >= totalLessons;

  SkillModule copyWith({
    String? id,
    String? name,
    String? description,
    String? iconEmoji,
    SkillType? skillType,
    int? totalLessons,
    int? completedLessons,
    bool? isLocked,
    List<String>? keyFeatures,
  }) {
    return SkillModule(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      iconEmoji: iconEmoji ?? this.iconEmoji,
      skillType: skillType ?? this.skillType,
      totalLessons: totalLessons ?? this.totalLessons,
      completedLessons: completedLessons ?? this.completedLessons,
      isLocked: isLocked ?? this.isLocked,
      keyFeatures: keyFeatures ?? this.keyFeatures,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        iconEmoji,
        skillType,
        totalLessons,
        completedLessons,
        isLocked,
        keyFeatures,
      ];
}

enum SkillType {
  listening,
  speaking,
  reading,
  writing,
}

class UserProgress extends Equatable {
  final int totalLessonsCompleted;
  final int totalTimeSpent; // in minutes
  final int currentStreak;
  final Map<SkillType, int> skillScores;

  const UserProgress({
    this.totalLessonsCompleted = 0,
    this.totalTimeSpent = 0,
    this.currentStreak = 0,
    this.skillScores = const {},
  });

  UserProgress copyWith({
    int? totalLessonsCompleted,
    int? totalTimeSpent,
    int? currentStreak,
    Map<SkillType, int>? skillScores,
  }) {
    return UserProgress(
      totalLessonsCompleted: totalLessonsCompleted ?? this.totalLessonsCompleted,
      totalTimeSpent: totalTimeSpent ?? this.totalTimeSpent,
      currentStreak: currentStreak ?? this.currentStreak,
      skillScores: skillScores ?? this.skillScores,
    );
  }

  @override
  List<Object?> get props => [
        totalLessonsCompleted,
        totalTimeSpent,
        currentStreak,
        skillScores,
      ];
}
