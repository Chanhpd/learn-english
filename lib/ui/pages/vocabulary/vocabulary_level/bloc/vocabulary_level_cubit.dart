import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'vocabulary_level_state.dart';

/// Cubit để quản lý state của Vocabulary Levels
/// Tuân theo Single Responsibility - chỉ quản lý state và business logic của levels
class VocabularyLevelCubit extends Cubit<VocabularyLevelState> {
  VocabularyLevelCubit() : super(const VocabularyLevelInitial());

  /// Load HSK levels (hardcoded for better performance)
  Future<void> loadLevels() async {
    try {
      emit(const VocabularyLevelLoading());

      // Simulate minimal delay for smooth UX
      await Future.delayed(const Duration(milliseconds: 200));
      
      // Hardcoded HSK levels
      final levels = _getHardcodedHskLevels();
      
      emit(VocabularyLevelLoaded(levels: levels));
    } catch (e) {
      emit(VocabularyLevelError(e.toString()));
    }
  }

  /// Get hardcoded HSK levels
  List<LevelItem> _getHardcodedHskLevels() {
    return [
      LevelItem(
        id: 'hsk1',
        categoryId: 1,
        code: 'HSK1',
        title: 'HSK 1',
        titleZh: '汉语水平考试一级',
        description: 'hsk1Description', // localization key
        color: const Color(0xFF87CEEB),
        lightColor: const Color(0xFFE3F2FD),
        lessonCount: 15,
        progress: 0.0,
        isLocked: false,
      ),
      LevelItem(
        id: 'hsk2',
        categoryId: 2,
        code: 'HSK2',
        title: 'HSK 2',
        titleZh: '汉语水平考试二级',
        description: 'hsk2Description', // localization key
        color: const Color(0xFF64B5F6),
        lightColor: const Color(0xFFE1F5FE),
        lessonCount: 20,
        progress: 0.0,
        isLocked: false,
      ),
      LevelItem(
        id: 'hsk3',
        categoryId: 3,
        code: 'HSK3',
        title: 'HSK 3',
        titleZh: '汉语水平考试三级',
        description: 'hsk3Description', // localization key
        color: const Color(0xFF81C784),
        lightColor: const Color(0xFFE8F5E9),
        lessonCount: 30,
        progress: 0.0,
        isLocked: false,
      ),
      LevelItem(
        id: 'hsk4',
        categoryId: 4,
        code: 'HSK4',
        title: 'HSK 4',
        titleZh: '汉语水平考试四级',
        description: 'hsk4Description', // localization key
        color: const Color(0xFF4DB6AC),
        lightColor: const Color(0xFFE0F2F1),
        lessonCount: 40,
        progress: 0.0,
        isLocked: false,
      ),
      LevelItem(
        id: 'hsk5',
        categoryId: 5,
        code: 'HSK5',
        title: 'HSK 5',
        titleZh: '汉语水平考试五级',
        description: 'hsk5Description', // localization key
        color: const Color(0xFF9575CD),
        lightColor: const Color(0xFFF3E5F5),
        lessonCount: 50,
        progress: 0.0,
        isLocked: false,
      ),
      LevelItem(
        id: 'hsk6',
        categoryId: 6,
        code: 'HSK6',
        title: 'HSK 6',
        titleZh: '汉语水平考试六级',
        description: 'hsk6Description', // localization key
        color: const Color(0xFFBA68C8),
        lightColor: const Color(0xFFF8E1F7),
        lessonCount: 60,
        progress: 0.0,
        isLocked: false,
      ),
    ];
  }

  /// Search levels by query
  void searchLevels(String query) {
    if (state is VocabularyLevelLoaded) {
      final currentState = state as VocabularyLevelLoaded;
      
      if (query.isEmpty) {
        emit(currentState.copyWith(searchQuery: null));
      } else {
        emit(currentState.copyWith(searchQuery: query));
      }
    }
  }

  /// Get filtered levels based on search query
  List<LevelItem> getFilteredLevels() {
    if (state is VocabularyLevelLoaded) {
      final currentState = state as VocabularyLevelLoaded;
      
      if (currentState.searchQuery == null || currentState.searchQuery!.isEmpty) {
        return currentState.levels;
      }
      
      final query = currentState.searchQuery!.toLowerCase();
      return currentState.levels
          .where((level) =>
              level.code.toLowerCase().contains(query) ||
              level.title.toLowerCase().contains(query) ||
              level.description.toLowerCase().contains(query))
          .toList();
    }
    return [];
  }

  /// Select a level
  void selectLevel(String levelCode) {
    if (state is VocabularyLevelLoaded) {
      final currentState = state as VocabularyLevelLoaded;
      emit(currentState.copyWith(selectedLevel: levelCode));
    }
  }

  /// Get level by code
  LevelItem? getLevel(String levelCode) {
    if (state is VocabularyLevelLoaded) {
      final currentState = state as VocabularyLevelLoaded;
      try {
        return currentState.levels.firstWhere((level) => level.code == levelCode);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Update level progress
  void updateLevelProgress(String levelCode, double progress) {
    if (state is VocabularyLevelLoaded) {
      final currentState = state as VocabularyLevelLoaded;
      final updatedLevels = currentState.levels.map((level) {
        if (level.code == levelCode) {
          return level.copyWith(progress: progress.clamp(0.0, 1.0));
        }
        return level;
      }).toList();
      
      emit(currentState.copyWith(levels: updatedLevels));
    }
  }
}
