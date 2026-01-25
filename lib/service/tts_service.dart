import 'package:flutter_tts/flutter_tts.dart';
import '../utils/logger.dart';

final _logger = MyLogger();

/// Service quản lý Text-to-Speech cho phát âm từ vựng
/// Hỗ trợ đa ngôn ngữ: Tiếng Trung (zh-CN), Tiếng Anh (en-US), Tiếng Việt (vi-VN)
class TtsService {
  static final TtsService _instance = TtsService._internal();
  factory TtsService() => _instance;
  
  late FlutterTts _flutterTts;
  bool _isInitialized = false;
  String _currentLanguage = 'zh-CN';
  
  TtsService._internal() {
    _initializeTts();
  }

  Future<void> _initializeTts() async {
    try {
      _flutterTts = FlutterTts();
      
      // Configure TTS settings
      await _flutterTts.setLanguage(_currentLanguage);
      await _flutterTts.setSpeechRate(0.4); // Tốc độ nói (0.0 - 1.0, mặc định 0.5)
      await _flutterTts.setVolume(1.0); // Âm lượng (0.0 - 1.0)
      await _flutterTts.setPitch(1.0); // Cao độ giọng nói (0.5 - 2.0)
      
      // Set up callbacks
      _flutterTts.setStartHandler(() {
        _logger.d('[TTS] Speech started');
      });

      _flutterTts.setCompletionHandler(() {
        _logger.d('[TTS] Speech completed');
      });

      _flutterTts.setErrorHandler((msg) {
        _logger.e('[TTS] Error: $msg');
      });

      _isInitialized = true;
      _logger.i('[TTS] Initialized successfully with language: $_currentLanguage');
    } catch (e) {
      _logger.e('[TTS] Initialization failed: $e');
      _isInitialized = false;
    }
  }

  /// Phát âm văn bản với ngôn ngữ cụ thể
  /// 
  /// [text] - Văn bản cần phát âm
  /// [language] - Mã ngôn ngữ (zh-CN, en-US, vi-VN)
  Future<void> speak(String text, {String? language}) async {
    if (!_isInitialized) {
      _logger.w('[TTS] Not initialized, initializing now...');
      await _initializeTts();
    }

    try {
      // Nếu có ngôn ngữ khác, đổi ngôn ngữ
      if (language != null && language != _currentLanguage) {
        await setLanguage(language);
      }

      _logger.i('[TTS] Speaking: "$text" in $_currentLanguage');
      await _flutterTts.speak(text);
    } catch (e) {
      _logger.e('[TTS] Speak error: $e');
    }
  }

  /// Phát âm từ vựng tiếng Trung (sử dụng pinyin hoặc simplified)
  /// 
  /// Ưu tiên phát âm theo thứ tự:
  /// 1. Pinyin (nếu có)
  /// 2. Simplified Chinese
  Future<void> speakChinese({
    String? pinyin,
    String? simplified,
    String? word,
  }) async {
    // Ưu tiên pinyin cho phát âm chính xác hơn
    final textToSpeak = pinyin ?? simplified ?? word;
    
    if (textToSpeak == null || textToSpeak.isEmpty) {
      _logger.w('[TTS] No text to speak');
      return;
    }

    await speak(textToSpeak, language: 'zh-CN');
  }

  /// Phát âm tiếng Anh
  Future<void> speakEnglish(String text) async {
    await speak(text, language: 'en-US');
  }

  /// Phát âm tiếng Việt
  Future<void> speakVietnamese(String text) async {
    await speak(text, language: 'vi-VN');
  }

  /// Đổi ngôn ngữ TTS
  Future<void> setLanguage(String language) async {
    try {
      await _flutterTts.setLanguage(language);
      _currentLanguage = language;
      _logger.i('[TTS] Language changed to: $language');
    } catch (e) {
      _logger.e('[TTS] Failed to change language: $e');
    }
  }

  /// Dừng phát âm
  Future<void> stop() async {
    try {
      await _flutterTts.stop();
      _logger.d('[TTS] Stopped');
    } catch (e) {
      _logger.e('[TTS] Stop error: $e');
    }
  }

  /// Tạm dừng phát âm
  Future<void> pause() async {
    try {
      await _flutterTts.pause();
      _logger.d('[TTS] Paused');
    } catch (e) {
      _logger.e('[TTS] Pause error: $e');
    }
  }

  /// Thiết lập tốc độ nói
  /// [rate] - Giá trị từ 0.0 (chậm nhất) đến 1.0 (nhanh nhất)
  Future<void> setSpeechRate(double rate) async {
    try {
      await _flutterTts.setSpeechRate(rate);
      _logger.d('[TTS] Speech rate set to: $rate');
    } catch (e) {
      _logger.e('[TTS] Set speech rate error: $e');
    }
  }

  /// Thiết lập âm lượng
  /// [volume] - Giá trị từ 0.0 (im lặng) đến 1.0 (to nhất)
  Future<void> setVolume(double volume) async {
    try {
      await _flutterTts.setVolume(volume);
      _logger.d('[TTS] Volume set to: $volume');
    } catch (e) {
      _logger.e('[TTS] Set volume error: $e');
    }
  }

  /// Thiết lập cao độ giọng nói
  /// [pitch] - Giá trị từ 0.5 (thấp) đến 2.0 (cao)
  Future<void> setPitch(double pitch) async {
    try {
      await _flutterTts.setPitch(pitch);
      _logger.d('[TTS] Pitch set to: $pitch');
    } catch (e) {
      _logger.e('[TTS] Set pitch error: $e');
    }
  }

  /// Lấy danh sách ngôn ngữ có sẵn
  Future<List<dynamic>> getLanguages() async {
    try {
      final languages = await _flutterTts.getLanguages;
      _logger.d('[TTS] Available languages: $languages');
      return languages;
    } catch (e) {
      _logger.e('[TTS] Get languages error: $e');
      return [];
    }
  }

  /// Lấy danh sách giọng nói có sẵn
  Future<List<dynamic>> getVoices() async {
    try {
      final voices = await _flutterTts.getVoices;
      _logger.d('[TTS] Available voices: $voices');
      return voices;
    } catch (e) {
      _logger.e('[TTS] Get voices error: $e');
      return [];
    }
  }

  /// Kiểm tra TTS có khả dụng không
  bool get isInitialized => _isInitialized;

  /// Lấy ngôn ngữ hiện tại
  String get currentLanguage => _currentLanguage;

  /// Dispose TTS service
  Future<void> dispose() async {
    try {
      await _flutterTts.stop();
      _logger.i('[TTS] Disposed');
    } catch (e) {
      _logger.e('[TTS] Dispose error: $e');
    }
  }
}
