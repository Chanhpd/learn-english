import 'package:flutter_tts/flutter_tts.dart';

enum TtsState { playing, stopped, paused, continued }

class TtsServices {
  static final TtsServices _instance = TtsServices._internal();
  factory TtsServices() => _instance;

  FlutterTts? _flutterTts;
  TtsState _ttsState = TtsState.stopped;

  final String _englishLanguageCode = 'en-US';

  TtsServices._internal() {
    _initTts();
  }

  Future<void> _initTts() async {
    _flutterTts = FlutterTts();
    if (_flutterTts != null) {
      await _flutterTts!.setSharedInstance(true);
      await _flutterTts!.setIosAudioCategory(
        IosTextToSpeechAudioCategory.playback,
        [
          IosTextToSpeechAudioCategoryOptions.allowBluetooth,
          IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
          IosTextToSpeechAudioCategoryOptions.mixWithOthers,
        ],
        IosTextToSpeechAudioMode.defaultMode,
      );

      _flutterTts!.setStartHandler(() {
        _ttsState = TtsState.playing;
      });

      _flutterTts!.setCompletionHandler(() {
        _ttsState = TtsState.stopped;
      });

      _flutterTts!.setErrorHandler((message) {
        _ttsState = TtsState.stopped;
      });

      _flutterTts!.setCancelHandler(() {
        _ttsState = TtsState.stopped;
      });
    }
  }

  Future<void> speak(String text) async {
    if (_flutterTts == null) {
      await _initTts();
    }

    if (_ttsState == TtsState.playing) {
      await stop();
    }

    // Set language to English
    await _flutterTts!.setLanguage(_englishLanguageCode);

    // Set speech rate and pitch
    await _flutterTts!.setSpeechRate(0.5);
    await _flutterTts!.setPitch(1.0);

    await _flutterTts!.speak(text);
  }

  Future<void> stop() async {
    if (_flutterTts != null) {
      await _flutterTts!.stop();
    }
    _ttsState = TtsState.stopped;
  }

  Future<void> dispose() async {
    if (_flutterTts != null) {
      await _flutterTts!.stop();
      _flutterTts = null;
    }
  }
}
