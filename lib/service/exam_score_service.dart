import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

/// Service to manage exam scores and calculate averages
class ExamScoreService {
  final SharedPreferences _prefs;
  static const String _examScoresKey = 'exam_scores';
  static const int _maxScoresToKeep = 50; // Keep last 50 exam scores

  ExamScoreService(this._prefs);

  /// Save an exam result
  Future<void> saveExamScore({
    required String examId,
    required String examTitle,
    required int correctAnswers,
    required int totalQuestions,
    required DateTime completedAt,
  }) async {
    final scores = await getAllScores();
    
    final newScore = ExamScore(
      examId: examId,
      examTitle: examTitle,
      correctAnswers: correctAnswers,
      totalQuestions: totalQuestions,
      percentage: (correctAnswers / totalQuestions * 100).round(),
      completedAt: completedAt,
    );

    // Add new score at the beginning
    scores.insert(0, newScore);

    // Keep only the most recent scores
    if (scores.length > _maxScoresToKeep) {
      scores.removeRange(_maxScoresToKeep, scores.length);
    }

    // Save to preferences
    final jsonList = scores.map((score) => score.toJson()).toList();
    await _prefs.setString(_examScoresKey, jsonEncode(jsonList));
  }

  /// Get all exam scores
  Future<List<ExamScore>> getAllScores() async {
    final jsonString = _prefs.getString(_examScoresKey);
    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList
          .map((json) => ExamScore.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Calculate average exam score
  Future<double> getAverageScore() async {
    final scores = await getAllScores();
    if (scores.isEmpty) return 0.0;

    final total = scores.fold<int>(
      0,
      (sum, score) => sum + score.percentage,
    );

    return total / scores.length;
  }

  /// Get total number of exams completed
  Future<int> getTotalExamsCompleted() async {
    final scores = await getAllScores();
    return scores.length;
  }

  /// Get highest score
  Future<int> getHighestScore() async {
    final scores = await getAllScores();
    if (scores.isEmpty) return 0;

    return scores
        .map((score) => score.percentage)
        .reduce((a, b) => a > b ? a : b);
  }

  /// Get recent exam scores (last N exams)
  Future<List<ExamScore>> getRecentScores({int limit = 10}) async {
    final scores = await getAllScores();
    return scores.take(limit).toList();
  }

  /// Clear all exam scores
  Future<void> clearAllScores() async {
    await _prefs.remove(_examScoresKey);
  }
}

/// Model for exam score
class ExamScore {
  final String examId;
  final String examTitle;
  final int correctAnswers;
  final int totalQuestions;
  final int percentage;
  final DateTime completedAt;

  ExamScore({
    required this.examId,
    required this.examTitle,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.percentage,
    required this.completedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'examId': examId,
      'examTitle': examTitle,
      'correctAnswers': correctAnswers,
      'totalQuestions': totalQuestions,
      'percentage': percentage,
      'completedAt': completedAt.toIso8601String(),
    };
  }

  factory ExamScore.fromJson(Map<String, dynamic> json) {
    return ExamScore(
      examId: json['examId'] as String,
      examTitle: json['examTitle'] as String,
      correctAnswers: json['correctAnswers'] as int,
      totalQuestions: json['totalQuestions'] as int,
      percentage: json['percentage'] as int,
      completedAt: DateTime.parse(json['completedAt'] as String),
    );
  }
}
