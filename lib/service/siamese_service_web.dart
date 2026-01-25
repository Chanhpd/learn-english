import 'dart:typed_data';

import '../utils/logger.dart';

/// Web stub implementation of SiameseService
/// TFLite is not supported on web, so this provides no-op implementation
class SiameseService {
  static const int IMG_SIZE = 128;
  static const String MODEL_PATH = 'assets/models/siamese_model_full.tflite';

  bool get isModelLoaded => false;

  /// Load model (no-op on web)
  Future<void> loadModel() async {
    logger.w('SIAMESE: TFLite is not supported on web platform');
  }

  /// Preprocess image (no-op on web)
  Float32List preprocessImageFromBytes(Uint8List imageBytes) {
    logger.w('SIAMESE: TFLite is not supported on web platform');
    return Float32List(1 * IMG_SIZE * IMG_SIZE * 1);
  }

  /// Compare two images (returns default value on web)
  Future<double> compareImages({
    required Uint8List referenceImageBytes,
    required Uint8List userImageBytes,
  }) async {
    logger.w('SIAMESE: TFLite is not supported on web platform');
    // Return a default distance value
    return 0.5;
  }

  /// Convert distance to score (0-100)
  double calculateScore(double distance) {
    const double maxDistance = 1.5;
    const double minDistance = 0.0;

    distance = distance.clamp(minDistance, maxDistance);
    double score = 100 * (1 - (distance / maxDistance));

    return score.clamp(0, 100);
  }

  /// Get score interpretation based on score value
  String getScoreInterpretation(double score) {
    if (score >= 90) return 'Xuất sắc';
    if (score >= 80) return 'Tốt';
    if (score >= 70) return 'Khá';
    if (score >= 60) return 'Trung bình';
    return 'Cần cải thiện';
  }

  /// Dispose model (no-op on web)
  void dispose() {
    logger.d('SIAMESE: Disposing model (web stub)...');
  }
}
