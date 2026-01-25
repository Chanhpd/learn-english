
import 'package:flutter/services.dart';

import '../models/exam/hsk_exam_models.dart';
import '../utils/logger.dart';

final _logger = MyLogger();

/// Repository for loading and managing HSK exam data
abstract class ExamRepository {
  /// Load all exams for a specific HSK level
  Future<HskLevelExams> loadExamsByLevel(int level);

  /// Load a specific exam by ID
  Future<HskExam?> loadExamById(String examId, int level);

  /// Get all available levels
  List<int> getAvailableLevels();
}

/// Implementation of ExamRepository loading from local JSON assets
class ExamRepositoryImpl implements ExamRepository {
  final Map<int, HskLevelExams> _cache = {};

  @override
  List<int> getAvailableLevels() {
    // Currently supporting HSK 1 and HSK 2
    return [1, 2];
  }

  @override
  Future<HskLevelExams> loadExamsByLevel(int level) async {
    // Check cache first
    if (_cache.containsKey(level)) {
      return _cache[level]!;
    }

    try {
      final String jsonPath = 'assets/db/json/HSK${level}_all_exams.json';
      final String jsonString = await rootBundle.loadString(jsonPath);
      final HskLevelExams exams = HskExamLoader.loadFromJson(jsonString);
      
      // Cache the result
      _cache[level] = exams;
      
      _logger.i('[ExamRepository] Loaded ${exams.totalExams} exams for HSK $level');
      return exams;
    } catch (e) {
      _logger.e('[ExamRepository] Error loading exams for level $level: $e');
      rethrow;
    }
  }

  @override
  Future<HskExam?> loadExamById(String examId, int level) async {
    try {
      final HskLevelExams levelExams = await loadExamsByLevel(level);
      return levelExams.exams.firstWhere(
        (exam) => exam.examId == examId,
        orElse: () => throw Exception('Exam not found: $examId'),
      );
    } catch (e) {
      _logger.e('[ExamRepository] Error loading exam $examId: $e');
      return null;
    }
  }

  /// Clear cache
  void clearCache() {
    _cache.clear();
  }
}
