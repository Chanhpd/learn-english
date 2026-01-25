import '../di/service_locator.dart';
import '../service/exam_score_service.dart';

/// Helper class to save exam results easily from any page
class ExamResultHelper {
  static final ExamScoreService _examScoreService = getIt<ExamScoreService>();

  /// Save exam result after completion
  /// Call this from exam result page or after exam completion
  static Future<void> saveExamResult({
    required String examId,
    required String examTitle,
    required int correctAnswers,
    required int totalQuestions,
  }) async {
    await _examScoreService.saveExamScore(
      examId: examId,
      examTitle: examTitle,
      correctAnswers: correctAnswers,
      totalQuestions: totalQuestions,
      completedAt: DateTime.now(),
    );
  }

  /// Get average exam score
  static Future<double> getAverageScore() async {
    return await _examScoreService.getAverageScore();
  }

  /// Get total exams completed
  static Future<int> getTotalExamsCompleted() async {
    return await _examScoreService.getTotalExamsCompleted();
  }
}
