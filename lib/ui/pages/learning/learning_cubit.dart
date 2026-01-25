import 'package:flutter_bloc/flutter_bloc.dart';
import 'learning_state.dart';

class LearningCubit extends Cubit<LearningState> {
  LearningCubit() : super(const LearningState()) {
    _initializeData();
  }

  void _initializeData() {
    emit(state.copyWith(isLoading: true));
    
    Future.delayed(const Duration(milliseconds: 800), () {
      _loadMockData();
    });
  }

  void _loadMockData() {
    final mockSkillModules = [
      const SkillModule(
        id: 'listening',
        name: 'Listening',
        description: 'Improve your listening comprehension with audio exercises',
        iconEmoji: '🎧',
        skillType: SkillType.listening,
        totalLessons: 20,
        completedLessons: 8,
        keyFeatures: [
          'Audio Player Controls',
          'Multiple Choice Questions',
          'Progress Tracking',
          'Difficulty Levels'
        ],
      ),
      const SkillModule(
        id: 'speaking',
        name: 'Speaking',
        description: 'Practice pronunciation with AI speech recognition',
        iconEmoji: '🗣️',
        skillType: SkillType.speaking,
        totalLessons: 15,
        completedLessons: 5,
        keyFeatures: [
          'Speech-to-Text AI',
          'Pronunciation Feedback',
          'Voice Recording',
          'Accent Training'
        ],
      ),
      const SkillModule(
        id: 'reading',
        name: 'Reading',
        description: 'Enhance reading comprehension with various texts',
        iconEmoji: '📖',
        skillType: SkillType.reading,
        totalLessons: 25,
        completedLessons: 12,
        keyFeatures: [
          'Text Comprehension',
          'Vocabulary Building',
          'Reading Speed',
          'Multiple Formats'
        ],
      ),
      const SkillModule(
        id: 'writing',
        name: 'Writing',
        description: 'Improve writing skills with AI-powered feedback',
        iconEmoji: '✍️',
        skillType: SkillType.writing,
        totalLessons: 18,
        completedLessons: 3,
        keyFeatures: [
          'AI Grammar Check',
          'Writing Feedback',
          'Vocabulary Suggestions',
          'Essay Scoring'
        ],
      ),
    ];

    final mockProgress = UserProgress(
      totalLessonsCompleted: 28,
      totalTimeSpent: 180, // 3 hours
      currentStreak: 7,
      skillScores: {
        SkillType.listening: 85,
        SkillType.speaking: 72,
        SkillType.reading: 90,
        SkillType.writing: 68,
      },
    );

    emit(state.copyWith(
      isLoading: false,
      skillModules: mockSkillModules,
      userProgress: mockProgress,
    ));
  }

  void refreshData() {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    Future.delayed(const Duration(milliseconds: 1000), () {
      _loadMockData();
    });
  }

  void selectSkillModule(SkillModule module) {
    if (module.isLocked) {
      emit(state.copyWith(
        errorMessage: 'This module is locked. Complete previous modules to unlock.',
      ));
      return;
    }

    // Navigate to specific skill module
    // This will be handled by the UI layer
  }

  void updateModuleProgress(String moduleId, int completedLessons) {
    final updatedModules = state.skillModules.map((module) {
      if (module.id == moduleId) {
        return module.copyWith(completedLessons: completedLessons);
      }
      return module;
    }).toList();

    // Update overall progress
    final totalCompleted = updatedModules
        .map((m) => m.completedLessons)
        .reduce((a, b) => a + b);

    final updatedProgress = state.userProgress.copyWith(
      totalLessonsCompleted: totalCompleted,
    );

    emit(state.copyWith(
      skillModules: updatedModules,
      userProgress: updatedProgress,
    ));
  }

  void clearError() {
    emit(state.copyWith(errorMessage: null));
  }

  void handleError(String errorMessage) {
    emit(state.copyWith(
      isLoading: false,
      errorMessage: errorMessage,
    ));
  }

  SkillModule? getSkillModule(SkillType skillType) {
    try {
      return state.skillModules.firstWhere(
        (module) => module.skillType == skillType,
      );
    } catch (e) {
      return null;
    }
  }

  double getOverallProgress() {
    if (state.skillModules.isEmpty) return 0.0;
    
    final totalLessons = state.skillModules
        .map((m) => m.totalLessons)
        .reduce((a, b) => a + b);
    
    final completedLessons = state.skillModules
        .map((m) => m.completedLessons)
        .reduce((a, b) => a + b);
    
    return totalLessons > 0 ? completedLessons / totalLessons : 0.0;
  }
}
