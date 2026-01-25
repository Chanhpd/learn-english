part of 'vocabulary_detail_list_cubit.dart';

abstract class VocabularyDetailListState extends Equatable {
  const VocabularyDetailListState();

  @override
  List<Object?> get props => [];
}

class VocabularyDetailListInitial extends VocabularyDetailListState {
  const VocabularyDetailListInitial();
}

class VocabularyDetailListLoading extends VocabularyDetailListState {
  const VocabularyDetailListLoading();
}

class VocabularyDetailListLoaded extends VocabularyDetailListState {
  // New: Vocabularies from API
  final List<Vocabulary> vocabularies;
  final Topic? topic;
  final Set<String> expandedItems;
  
  // New: Topics list by level
  final List<Topic> topics;
  final Set<int> expandedTopics; // Track which topics are expanded
  
  // Deprecated: Old lessons structure
  final List<LessonItem> lessons;
  final Set<int> expandedLessons;

  const VocabularyDetailListLoaded({
    this.vocabularies = const [],
    this.topic,
    this.expandedItems = const {},
    this.topics = const [],
    this.expandedTopics = const {},
    this.lessons = const [],
    this.expandedLessons = const {},
  });

  VocabularyDetailListLoaded copyWith({
    List<Vocabulary>? vocabularies,
    Topic? topic,
    Set<String>? expandedItems,
    List<Topic>? topics,
    Set<int>? expandedTopics,
    List<LessonItem>? lessons,
    Set<int>? expandedLessons,
  }) {
    return VocabularyDetailListLoaded(
      vocabularies: vocabularies ?? this.vocabularies,
      topic: topic ?? this.topic,
      expandedItems: expandedItems ?? this.expandedItems,
      topics: topics ?? this.topics,
      expandedTopics: expandedTopics ?? this.expandedTopics,
      lessons: lessons ?? this.lessons,
      expandedLessons: expandedLessons ?? this.expandedLessons,
    );
  }

  @override
  List<Object?> get props => [
        vocabularies,
        topic,
        expandedItems,
        topics,
        expandedTopics,
        lessons,
        expandedLessons,
      ];
}

class VocabularyDetailListError extends VocabularyDetailListState {
  final String message;

  const VocabularyDetailListError(this.message);

  @override
  List<Object?> get props => [message];
}

// Domain model for lesson item (deprecated - kept for backward compatibility)
class LessonItem extends Equatable {
  final int id;
  final String title;
  final bool isCompleted;
  final double progress;

  const LessonItem({
    required this.id,
    required this.title,
    this.isCompleted = false,
    this.progress = 0.0,
  });

  LessonItem copyWith({
    int? id,
    String? title,
    bool? isCompleted,
    double? progress,
  }) {
    return LessonItem(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      progress: progress ?? this.progress,
    );
  }

  @override
  List<Object?> get props => [id, title, isCompleted, progress];
}
