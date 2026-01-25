import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/src/util/list_shape_extension.dart';

import '../utils/logger.dart';

/// Service for running Siamese model inference locally
/// Handles model loading, image preprocessing, and similarity scoring
class SiameseService {
  Interpreter? _interpreter;
  static const int IMG_SIZE = 128;
  static const String MODEL_PATH = 'assets/models/siamese_model_full.tflite';

  bool get isModelLoaded => _interpreter != null;

  /// Initialize and load the TFLite model
  Future<void> loadModel() async {
    try {
      logger.i('SIAMESE: Loading model from $MODEL_PATH...');
      _interpreter = await Interpreter.fromAsset(MODEL_PATH);
      logger.i('SIAMESE: ✅ Model loaded successfully!');

      // Print input/output shapes for debugging
      final inputTensors = _interpreter!.getInputTensors();
      final outputTensors = _interpreter!.getOutputTensors();
      logger.d('SIAMESE: Input tensors: $inputTensors');
      logger.d('SIAMESE: Output tensors: $outputTensors');
    } catch (e) {
      logger.e('SIAMESE: ❌ Error loading model: $e');
      rethrow;
    }
  }

  /// Preprocess image from Uint8List to (128, 128, 1) normalized [0, 1]
  Float32List preprocessImageFromBytes(Uint8List imageBytes) {
    logger.d('SIAMESE: Preprocessing image (${imageBytes.length} bytes)...');

    // Decode image
    img.Image? image = img.decodeImage(imageBytes);

    if (image == null) {
      throw Exception('Failed to decode image');
    }

    logger.d('SIAMESE: Original image size: ${image.width}x${image.height}');

    // Convert to grayscale
    img.Image grayscale = img.grayscale(image);

    // Resize to 128x128
    img.Image resized = img.copyResize(
      grayscale,
      width: IMG_SIZE,
      height: IMG_SIZE,
      interpolation: img.Interpolation.linear,
    );

    logger.d('SIAMESE: Resized to ${resized.width}x${resized.height}');

    // Convert to Float32List and normalize [0, 1]
    Float32List inputData = Float32List(1 * IMG_SIZE * IMG_SIZE * 1);
    int pixelIndex = 0;

    for (int y = 0; y < IMG_SIZE; y++) {
      for (int x = 0; x < IMG_SIZE; x++) {
        final pixel = resized.getPixel(x, y);
        // Get red channel (all channels are same in grayscale)
        final gray = pixel.r / 255.0;
        inputData[pixelIndex++] = gray;
      }
    }

    logger.d(
      'SIAMESE: Preprocessing complete. Generated ${inputData.length} floats',
    );
    return inputData;
  }

  /// Compare two images and return distance
  Future<double> compareImages({
    required Uint8List referenceImageBytes,
    required Uint8List userImageBytes,
  }) async {
    if (_interpreter == null) {
      throw Exception('Model not loaded. Call loadModel() first.');
    }

    logger.d('SIAMESE: Starting image comparison...');

    // Preprocess both images
    Float32List imgA = preprocessImageFromBytes(referenceImageBytes);
    Float32List imgB = preprocessImageFromBytes(userImageBytes);

    // Reshape to [1, 128, 128, 1]
    var inputA = imgA.reshape([1, IMG_SIZE, IMG_SIZE, 1]);
    var inputB = imgB.reshape([1, IMG_SIZE, IMG_SIZE, 1]);

    // Output buffer [1, 1]
    var output = List.filled(1 * 1, 0.0).reshape([1, 1]);

    // Run inference
    logger.d('SIAMESE: Running model inference...');
    final stopwatch = Stopwatch()..start();

    _interpreter!.runForMultipleInputs([inputA, inputB], {0: output});

    stopwatch.stop();
    logger.d(
      'SIAMESE: Inference completed in ${stopwatch.elapsedMilliseconds}ms',
    );

    double distance = output[0][0];
    logger.d('SIAMESE: Distance = $distance');

    return distance;
  }

  /// Convert distance to score (0-100)
  double calculateScore(double distance) {
    // Distance typically ranges from 0 to ~1.5
    // Lower distance = higher similarity = higher score
    const double maxDistance = 1.5;
    const double minDistance = 0.0;

    // Clamp distance
    distance = distance.clamp(minDistance, maxDistance);

    // Convert to score: 0 distance = 100 score, 1.5 distance = 0 score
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

  /// Dispose model and free resources
  void dispose() {
    logger.d('SIAMESE: Disposing model...');
    _interpreter?.close();
    _interpreter = null;
  }
}
