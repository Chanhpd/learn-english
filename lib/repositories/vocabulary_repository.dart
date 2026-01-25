import '../models/api/vocabulary_response.dart';
import '../models/entities/Word.dart';

abstract class VocabularyRepository {
  Future<VocabularyResponse> getRandomVocabularies({int? count});
  Future<VocabularyResponse> getVocabulariesByLevel(int level);
  Future<VocabularyResponse> searchVocabularies(String query);
  Future<Word> getWordById(int wordId);
}
