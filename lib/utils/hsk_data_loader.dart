import 'dart:convert';
import 'package:flutter/services.dart';
import '../utils/logger.dart';

/// Model for HSK vocabulary from JSON
class HskWord {
  final String word;        // w - Chinese word
  final String pinyin;      // p - Pinyin
  final String meaning;     // m - Vietnamese meaning

  HskWord({
    required this.word,
    required this.pinyin,
    required this.meaning,
  });

  factory HskWord.fromJson(Map<String, dynamic> json) {
    return HskWord(
      word: json['w'] as String,
      pinyin: json['p'] as String,
      meaning: json['m'] as String,
    );
  }
}

/// Singleton class to load and cache HSK data
class HskDataLoader {
  static final HskDataLoader _instance = HskDataLoader._internal();
  factory HskDataLoader() => _instance;
  HskDataLoader._internal();

  List<HskWord>? _hsk1Words;

  /// Load HSK1 vocabulary from JSON file
  Future<List<HskWord>> loadHsk1Words() async {
    // Return cached data if available
    if (_hsk1Words != null) {
      return _hsk1Words!;
    }

    try {
      logger.i('[HskDataLoader] Loading HSK1 vocabulary...');
      
      final String jsonString = await rootBundle.loadString(
        'assets/json/note/hsk_1.json',
      );
      
      final List<dynamic> jsonList = json.decode(jsonString);
      
      _hsk1Words = jsonList
          .map((json) => HskWord.fromJson(json as Map<String, dynamic>))
          .toList();
      
      logger.i('[HskDataLoader] Loaded ${_hsk1Words!.length} HSK1 words');
      
      return _hsk1Words!;
    } catch (e) {
      logger.e('[HskDataLoader] Error loading HSK1 data: $e');
      return [];
    }
  }

  /// Get random distractor words (excluding the correct answer)
  List<String> getRandomDistractors({
    required String correctWord,
    required int count,
  }) {
    if (_hsk1Words == null || _hsk1Words!.isEmpty) {
      logger.w('[HskDataLoader] HSK1 data not loaded yet');
      return [];
    }

    // Filter out the correct answer
    final availableWords = _hsk1Words!
        .where((word) => word.word != correctWord)
        .toList();

    if (availableWords.isEmpty) {
      return [];
    }

    // Shuffle and take random words
    availableWords.shuffle();
    return availableWords
        .take(count)
        .map((word) => word.word)
        .toList();
  }

  /// Clear cached data (useful for testing)
  void clearCache() {
    _hsk1Words = null;
  }
}
