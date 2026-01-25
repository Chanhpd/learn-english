import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

/// Service to track learning history
class LearningHistoryService {
  final SharedPreferences _prefs;
  static const String _learnedWordsKey = 'learned_words';

  LearningHistoryService(this._prefs);

  /// Add a word to learned history
  Future<void> addLearnedWord(String word) async {
    final Set<String> learnedWords = getLearnedWords();
    learnedWords.add(word);
    await _saveLearnedWords(learnedWords);
  }

  /// Add multiple words to learned history
  Future<void> addLearnedWords(List<String> words) async {
    final Set<String> learnedWords = getLearnedWords();
    learnedWords.addAll(words);
    await _saveLearnedWords(learnedWords);
  }

  /// Get all learned words
  Set<String> getLearnedWords() {
    final jsonString = _prefs.getString(_learnedWordsKey);
    if (jsonString == null || jsonString.isEmpty) {
      return <String>{};
    }

    try {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.cast<String>().toSet();
    } catch (e) {
      return <String>{};
    }
  }

  /// Get total count of learned words
  int getTotalLearnedWords() {
    return getLearnedWords().length;
  }

  /// Check if a word has been learned
  bool hasLearnedWord(String word) {
    return getLearnedWords().contains(word);
  }

  /// Remove a word from learned history
  Future<void> removeLearnedWord(String word) async {
    final Set<String> learnedWords = getLearnedWords();
    learnedWords.remove(word);
    await _saveLearnedWords(learnedWords);
  }

  /// Clear all learned words
  Future<void> clearAllLearnedWords() async {
    await _prefs.remove(_learnedWordsKey);
  }

  /// Save learned words to preferences
  Future<void> _saveLearnedWords(Set<String> words) async {
    final jsonList = words.toList();
    await _prefs.setString(_learnedWordsKey, jsonEncode(jsonList));
  }
}
