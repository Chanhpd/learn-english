import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../repositories/category_repository.dart';
import '../../../../../models/entities/topic.dart';
import '../../../../../models/entities/vocabulary.dart';
import '../../../../../utils/logger.dart';

part 'vocabulary_detail_list_state.dart';

final _logger = MyLogger();

class VocabularyDetailListCubit extends Cubit<VocabularyDetailListState> {
  final CategoryRepository? _categoryRepository;

  VocabularyDetailListCubit({
    CategoryRepository? categoryRepository,
  }) : _categoryRepository = categoryRepository,
       super(const VocabularyDetailListInitial());

  /// Load vocabularies by topic ID from API
  Future<void> loadVocabulariesByTopic(int topicId) async {
    try {
      emit(const VocabularyDetailListLoading());

      // TODO: Implement vocabulary loading when API is ready
      // For now, emit empty list
      final vocabularies = <Vocabulary>[];

      emit(
        VocabularyDetailListLoaded(
          vocabularies: vocabularies,
          topic: null,
          expandedItems: const {},
        ),
      );
    } catch (e) {
      emit(VocabularyDetailListError(e.toString()));
    }
  }

  /// Load vocabularies for learning mode (không emit loading state để giữ UI)
  Future<void> loadVocabulariesForMode(int topicId) async {
    try {
      // TODO: Implement vocabulary loading when API is ready
      final vocabularies = <Vocabulary>[];

      // Get current state
      final currentState = state;
      if (currentState is VocabularyDetailListLoaded) {
        // Update vocabularies nhưng giữ nguyên topics và expansion state
        emit(
          currentState.copyWith(
            vocabularies: vocabularies,
            topic: null,
          ),
        );
      } else {
        // First time loading
        emit(
          VocabularyDetailListLoaded(
            vocabularies: vocabularies,
            topic: null,
            expandedItems: const {},
          ),
        );
      }
    } catch (e) {
      _logger.e('[Cubit] Error loading vocabularies for mode: $e');
      throw Exception('Failed to load vocabularies: $e');
    }
  }

  /// Load topics by HSK level code from API
  Future<void> loadTopicsByLevel(String levelCode) async {
    try {
      _logger.i('[Cubit] Starting loadTopicsByLevel: $levelCode');
      emit(const VocabularyDetailListLoading());

      if (_categoryRepository == null) {
        _logger.e('[Cubit] CategoryRepository is null!');
        throw Exception('CategoryRepository not provided');
      }

      _logger.d('[Cubit] Calling repository...');
      // Load topics from API
      final topicEntities = await _categoryRepository.getTopicsByLevelCode(
        levelCode,
      );

      _logger.d('[Cubit] Got ${topicEntities.length} entities, converting to Topic models...');

      // Convert TopicEntity to Topic model
      final topics = topicEntities
          .map(
            (entity) {
              _logger.d('   Converting: ${entity.name}');
              return Topic(
                topicId: entity.id,
                name: entity.name,
                nameZh: entity.nameZh,
                description: entity.description,
                imageUrl: entity.imageUrl,
                category: null, // Category is int, we have string levelCode
                isActive: entity.isActive,
                sortOrder: entity.sortOrder,
                createdAt: entity.createdAt,
                updatedAt: entity.updatedAt,
              );
            },
          )
          .toList();

      _logger.i('[Cubit] Emitting VocabularyDetailListLoaded with ${topics.length} topics');
      emit(VocabularyDetailListLoaded(topics: topics));
    } catch (e) {
      _logger.e('[Cubit] Error in loadTopicsByLevel: ${e.toString()}');
      emit(VocabularyDetailListError(e.toString()));
    }
  }

  /// Load lessons for a specific level (deprecated - use loadVocabulariesByTopic instead)
  @Deprecated('Use loadVocabulariesByTopic instead')
  Future<void> loadLessons(String level) async {
    try {
      emit(const VocabularyDetailListLoading());

      // Simulate network/database delay
      await Future.delayed(const Duration(milliseconds: 500));

      final lessons = _generateLessons(level);
      emit(
        VocabularyDetailListLoaded(lessons: lessons, vocabularies: const []),
      );
    } catch (e) {
      emit(VocabularyDetailListError(e.toString()));
    }
  }

  /// Toggle vocabulary item expansion
  void toggleItemExpansion(String vocabularyId) {
    if (state is VocabularyDetailListLoaded) {
      final currentState = state as VocabularyDetailListLoaded;
      final expandedItems = Set<String>.from(currentState.expandedItems);

      if (expandedItems.contains(vocabularyId)) {
        expandedItems.remove(vocabularyId);
      } else {
        expandedItems.add(vocabularyId);
      }

      emit(currentState.copyWith(expandedItems: expandedItems));
    }
  }

  /// Toggle topic expansion to show 4 learning modes
  void toggleTopicExpansion(int topicId) {
    if (state is VocabularyDetailListLoaded) {
      final currentState = state as VocabularyDetailListLoaded;
      final expandedTopics = Set<int>.from(currentState.expandedTopics);

      if (expandedTopics.contains(topicId)) {
        expandedTopics.remove(topicId);
      } else {
        expandedTopics.add(topicId);
      }

      emit(currentState.copyWith(expandedTopics: expandedTopics));
    }
  }

  /// Toggle lesson expansion (deprecated)
  @Deprecated('Use toggleItemExpansion instead')
  void toggleLessonExpansion(int lessonId) {
    if (state is VocabularyDetailListLoaded) {
      final currentState = state as VocabularyDetailListLoaded;
      final expandedLessons = Set<int>.from(currentState.expandedLessons);

      if (expandedLessons.contains(lessonId)) {
        expandedLessons.remove(lessonId);
      } else {
        expandedLessons.add(lessonId);
      }

      emit(currentState.copyWith(expandedLessons: expandedLessons));
    }
  }

  /// Close all expanded items
  void closeAllItems() {
    if (state is VocabularyDetailListLoaded) {
      final currentState = state as VocabularyDetailListLoaded;
      emit(
        currentState.copyWith(
          expandedItems: const {},
          expandedLessons: const {},
        ),
      );
    }
  }

  /// Close all expanded lessons (deprecated)
  @Deprecated('Use closeAllItems instead')
  void closeAllLessons() {
    if (state is VocabularyDetailListLoaded) {
      final currentState = state as VocabularyDetailListLoaded;
      emit(currentState.copyWith(expandedLessons: const {}));
    }
  }

  /// Mark lesson as completed
  void markLessonCompleted(int lessonId) {
    if (state is VocabularyDetailListLoaded) {
      final currentState = state as VocabularyDetailListLoaded;
      final updatedLessons = currentState.lessons.map((lesson) {
        if (lesson.id == lessonId) {
          return lesson.copyWith(isCompleted: true, progress: 1.0);
        }
        return lesson;
      }).toList();

      emit(currentState.copyWith(lessons: updatedLessons));
    }
  }

  /// Update lesson progress
  void updateLessonProgress(int lessonId, double progress) {
    if (state is VocabularyDetailListLoaded) {
      final currentState = state as VocabularyDetailListLoaded;
      final updatedLessons = currentState.lessons.map((lesson) {
        if (lesson.id == lessonId) {
          return lesson.copyWith(progress: progress);
        }
        return lesson;
      }).toList();

      emit(currentState.copyWith(lessons: updatedLessons));
    }
  }

  /// Get lesson by ID
  LessonItem? getLesson(int lessonId) {
    if (state is VocabularyDetailListLoaded) {
      final currentState = state as VocabularyDetailListLoaded;
      try {
        return currentState.lessons.firstWhere(
          (lesson) => lesson.id == lessonId,
        );
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Check if lesson is expanded
  bool isLessonExpanded(int lessonId) {
    if (state is VocabularyDetailListLoaded) {
      return (state as VocabularyDetailListLoaded).expandedLessons.contains(
        lessonId,
      );
    }
    return false;
  }

  /// Private method to generate lessons for a level
  List<LessonItem> _generateLessons(String level) {
    final lessonCount = _getLessonCount(level);
    final lessons = <LessonItem>[];

    for (int i = 1; i <= lessonCount; i++) {
      lessons.add(
        LessonItem(
          id: i,
          title: _getLessonTitle(i),
          isCompleted: i <= 2, // Mock: 2 first lessons completed
          progress: i <= 2 ? 1.0 : 0.0,
        ),
      );
    }

    return lessons;
  }

  int _getLessonCount(String level) {
    switch (level) {
      case 'A1':
        return 32;
      case 'A2':
        return 52;
      case 'B1':
        return 58;
      case 'B2':
        return 64;
      case 'C1':
        return 48;
      case 'C2':
        return 36;
      default:
        return 30;
    }
  }

  String _getLessonTitle(int index) {
    final List<String> topics = [
      'Xin chào và tạm biệt',
      'People',
      'Số từ 0 đến 100',
      'Family',
      'Màu sắc',
      'Body',
      'Animals',
      'Food & Drinks',
      'Daily Activities',
      'Weather',
      'Clothes',
      'House & Home',
      'School',
      'Sports',
      'Time',
      'Travel',
      'Shopping',
      'Health',
      'Work',
      'Hobbies',
      'Technology',
      'Nature',
      'City',
      'Transport',
      'Emotions',
      'Celebrations',
      'Music',
      'Art',
      'Restaurant',
      'Hotel',
    ];

    if (index <= topics.length) {
      return topics[index - 1];
    }
    return 'Lesson $index';
  }
}
