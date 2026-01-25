import 'package:shared_preferences/shared_preferences.dart';
import '../ui/pages/vocabulary/widgets/memorize_card.dart';

/// Service to manage flashcard statistics storage
class FlashcardStorageService {
  final SharedPreferences _prefs;
  
  FlashcardStorageService(this._prefs);
  
  /// Get statistics for all flashcard categories
  Map<FlashcardCategory, int> getAllStats() {
    return {
      FlashcardCategory.favorite: _prefs.getInt('flashcard_favorite') ?? 0,
      FlashcardCategory.remember: _prefs.getInt('flashcard_remember') ?? 0,
      FlashcardCategory.dontKnow: _prefs.getInt('flashcard_dontKnow') ?? 0,
      FlashcardCategory.notSure: _prefs.getInt('flashcard_notSure') ?? 0,
    };
  }
  
  /// Save count for a specific category
  Future<void> saveCount(FlashcardCategory category, int count) async {
    await _prefs.setInt('flashcard_${category.name}', count);
  }
  
  /// Increment count for a category
  Future<void> incrementCount(FlashcardCategory category) async {
    final current = _prefs.getInt('flashcard_${category.name}') ?? 0;
    await _prefs.setInt('flashcard_${category.name}', current + 1);
  }
  
  /// Reset all statistics
  Future<void> resetAllStats() async {
    for (final category in FlashcardCategory.values) {
      await _prefs.setInt('flashcard_${category.name}', 0);
    }
  }
}
