part of 'vocabulary_level_cubit.dart';

abstract class VocabularyLevelState extends Equatable {
  const VocabularyLevelState();

  @override
  List<Object?> get props => [];
}

class VocabularyLevelInitial extends VocabularyLevelState {
  const VocabularyLevelInitial();
}

class VocabularyLevelLoading extends VocabularyLevelState {
  const VocabularyLevelLoading();
}

class VocabularyLevelLoaded extends VocabularyLevelState {
  final List<LevelItem> levels;
  final String? selectedLevel;
  final String? searchQuery;

  const VocabularyLevelLoaded({
    required this.levels,
    this.selectedLevel,
    this.searchQuery,
  });

  VocabularyLevelLoaded copyWith({
    List<LevelItem>? levels,
    String? selectedLevel,
    String? searchQuery,
  }) {
    return VocabularyLevelLoaded(
      levels: levels ?? this.levels,
      selectedLevel: selectedLevel ?? this.selectedLevel,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [levels, selectedLevel, searchQuery];
}

class VocabularyLevelError extends VocabularyLevelState {
  final String message;

  const VocabularyLevelError(this.message);

  @override
  List<Object?> get props => [message];
}

// Domain model for level item
class LevelItem extends Equatable {
  final String id;             // MongoDB _id for navigation
  final int categoryId;        // Category ID from API
  final String code;           // HSK1, HSK2, etc.
  final String title;          // Display title
  final String titleZh;        // Chinese title
  final String description;    // Level description
  final Color color;           // Primary color
  final Color lightColor;      // Light/background color
  final int lessonCount;       // Number of lessons
  final double progress;       // User progress (0.0 - 1.0)
  final bool isLocked;         // Whether user can access this level

  const LevelItem({
    required this.id,
    required this.categoryId,
    required this.code,
    required this.title,
    required this.titleZh,
    required this.description,
    required this.color,
    required this.lightColor,
    required this.lessonCount,
    this.progress = 0.0,
    this.isLocked = false,
  });

  LevelItem copyWith({
    String? id,
    int? categoryId,
    String? code,
    String? title,
    String? titleZh,
    String? description,
    Color? color,
    Color? lightColor,
    int? lessonCount,
    double? progress,
    bool? isLocked,
  }) {
    return LevelItem(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      code: code ?? this.code,
      title: title ?? this.title,
      titleZh: titleZh ?? this.titleZh,
      description: description ?? this.description,
      color: color ?? this.color,
      lightColor: lightColor ?? this.lightColor,
      lessonCount: lessonCount ?? this.lessonCount,
      progress: progress ?? this.progress,
      isLocked: isLocked ?? this.isLocked,
    );
  }

  @override
  List<Object?> get props => [
    id,
    categoryId,
    code,
    title,
    titleZh,
    description,
    color,
    lightColor,
    lessonCount,
    progress,
    isLocked,
  ];
}
