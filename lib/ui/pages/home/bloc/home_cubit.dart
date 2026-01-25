import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../di/service_locator.dart';
import '../../../../service/storage_service.dart';
import '../../../../service/streak_api_service.dart';
import 'package:learn_english/utils/logger.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final StorageService _storageService;
  final StreakApiService? _streakApiService;

  HomeCubit({
    StorageService? storageService,
    StreakApiService? streakApiService,
  })  : _storageService = storageService ?? getIt<StorageService>(),
        _streakApiService = streakApiService,
        super(const HomeState()) {
    _initializeData();
  }

  // Initialize data when cubit is created
  Future<void> _initializeData() async {
    emit(state.copyWith(isLoading: true));
    
    // Perform check-in when app opens (with API if available)
    await _performDailyCheckIn();
    
    // Load other data
    _loadMockData();
  }

  // Perform daily check-in - uses API if available, fallback to local
  Future<void> _performDailyCheckIn() async {
    try {
      if (_streakApiService != null) {
        // Try API first
        final response = await _streakApiService.performCheckIn();
        emit(state.copyWith(
          streakData: response.streakData,
          streakDays: response.streakData.streakCount,
        ));
        
        // Show message if already checked in
        if (response.alreadyCheckedIn) {
          emit(state.copyWith(
            errorMessage: response.message,
          ));
        }
      } else {
        // Fallback to local check-in
        final streakData = await _storageService.performCheckIn();
        emit(state.copyWith(
          streakData: streakData,
          streakDays: streakData.streakCount,
        ));
      }
    } catch (e) {
      // If API fails, use local storage
      logger.e('Check-in failed: $e. Using local storage.');
      final streakData = _storageService.getStreakData();
      emit(state.copyWith(
        streakData: streakData,
        streakDays: streakData.streakCount,
        errorMessage: 'Using offline mode',
      ));
    }
  }

  // Load mock data (replace with real data from repository later)
  void _loadMockData() {
    final mockLessons = [
      const LessonProgress(
        id: '1',
        title: 'Unit 1: Greetings',
        progress: 0.8,
        isCompleted: true,
        iconEmoji: '👋',
      ),
      const LessonProgress(
        id: '2',
        title: 'Unit 2: Family',
        progress: 0.3,
        isCompleted: false,
        iconEmoji: '👨‍👩‍👧‍👦',
      ),
      const LessonProgress(
        id: '3',
        title: 'Unit 3: Colors',
        progress: 0.0,
        isCompleted: false,
        iconEmoji: '🌈',
      ),
    ];

    // Get user name from storage
    final user = _storageService.getUser();
    final userName = user?.name ?? 'User';

    emit(state.copyWith(
      isLoading: false,
      userName: userName,
      completedLessonsToday: 3,
      totalLessonsToday: 5,
      completedDaysThisWeek: 5,
      totalDaysThisWeek: 7,
      learningTimeMinutes: 150, // 2h 30p
      goalTimeMinutes: 210, // 3h 30p
      // streakDays is set from streak data
      vocabularyCount: 120,
      pronunciationLessons: 8,
      recentLessons: mockLessons,
    ));
  }

  // Refresh data - sync with server if API available
  Future<void> refreshData() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    
    try {
      if (_streakApiService != null) {
        // Sync with server
        final streakData = await _streakApiService.syncStreakData();
        emit(state.copyWith(
          streakData: streakData,
          streakDays: streakData.streakCount,
        ));
      } else {
        // Refresh local check-in
        await _performDailyCheckIn();
      }
    } catch (e) {
      emit(state.copyWith(
        errorMessage: 'Failed to sync with server',
      ));
    }
    
    _loadMockData();
  }

  // Get statistics (API only)
  Future<StreakStatistics?> getStatistics() async {
    if (_streakApiService == null) return null;
    
    try {
      return await _streakApiService.getStatistics();
    } catch (e) {
      logger.e('Failed to get statistics: $e');
      return null;
    }
  }

  // Update daily progress
  void updateDailyProgress({
    int? completedLessons,
    int? totalLessons,
  }) {
    emit(state.copyWith(
      completedLessonsToday: completedLessons ?? state.completedLessonsToday,
      totalLessonsToday: totalLessons ?? state.totalLessonsToday,
    ));
  }

  // Update learning time
  void updateLearningTime(int minutes) {
    emit(state.copyWith(
      learningTimeMinutes: state.learningTimeMinutes + minutes,
    ));
  }

  // Complete a lesson
  void completeLesson(String lessonId) {
    final updatedLessons = state.recentLessons.map((lesson) {
      if (lesson.id == lessonId) {
        return lesson.copyWith(
          progress: 1.0,
          isCompleted: true,
        );
      }
      return lesson;
    }).toList();

    // Update completed lessons count if lesson was not completed before
    final wasCompleted = state.recentLessons
        .firstWhere((lesson) => lesson.id == lessonId)
        .isCompleted;
    
    final newCompletedCount = wasCompleted 
        ? state.completedLessonsToday 
        : state.completedLessonsToday + 1;

    emit(state.copyWith(
      recentLessons: updatedLessons,
      completedLessonsToday: newCompletedCount,
    ));
  }

  // Update lesson progress
  void updateLessonProgress(String lessonId, double progress) {
    final updatedLessons = state.recentLessons.map((lesson) {
      if (lesson.id == lessonId) {
        return lesson.copyWith(
          progress: progress,
          isCompleted: progress >= 1.0,
        );
      }
      return lesson;
    }).toList();

    emit(state.copyWith(recentLessons: updatedLessons));
  }

  // Handle error
  void handleError(String errorMessage) {
    emit(state.copyWith(
      isLoading: false,
      errorMessage: errorMessage,
    ));
  }

  // Clear error
  void clearError() {
    emit(state.copyWith(errorMessage: null));
  }

  // Simulate continuing learning
  void continueLearning() {
    // Find the first incomplete lesson
    final incompleteLesson = state.recentLessons
        .where((lesson) => !lesson.isCompleted)
        .isNotEmpty
        ? state.recentLessons.firstWhere((lesson) => !lesson.isCompleted)
        : null;

    if (incompleteLesson != null) {
      // Simulate progress
      final newProgress = (incompleteLesson.progress + 0.2).clamp(0.0, 1.0);
      updateLessonProgress(incompleteLesson.id, newProgress);
      
      // Add learning time
      updateLearningTime(15); // 15 minutes
    }
  }

  // Reset daily progress (for testing)
  void resetDailyProgress() {
    emit(state.copyWith(
      completedLessonsToday: 0,
      learningTimeMinutes: 0,
    ));
  }
}