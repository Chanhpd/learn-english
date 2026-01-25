import 'package:learn_english/utils/logger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/api/vocabulary_response.dart';
import '../../../repositories/vocabulary_repository.dart';
import '../../../service/vocabulary_sqlite_service.dart';
import 'vocabulary_state.dart';

class VocabularyCubit extends Cubit<VocabularyState> {
  final VocabularyRepository _repository;
  late final VocabularySqliteService _sqliteService;

  VocabularyCubit({required VocabularyRepository repository})
      : _repository = repository,
        super(const VocabularyInitial()) {
    // Initialize sqlite service if repository is sqlite service
    if (_repository is VocabularySqliteService) {
      _sqliteService = _repository;
    }
  }

  Future<void> loadRandomVocabularies({int? count}) async {
    try {
      emit(const VocabularyLoading());
      
      final response = await _repository.getRandomVocabularies(count: count);
      
      if (response.success) {
        emit(VocabularyLoaded(
          words: response.data,
          message: response.message,
        ));
      } else {
        emit(VocabularyError(message: response.message));
      }
    } catch (e) {
      if (e is ApiError) {
        emit(VocabularyError(
          message: e.message,
          errorCode: e.errorCode,
        ));
      } else {
        emit(VocabularyError(
          message: 'Failed to load vocabularies: ${e.toString()}',
        ));
      }
    }
  }

  Future<void> loadVocabulariesByLevel(int level) async {
    try {
      emit(const VocabularyLoading());
      
      final response = await _repository.getVocabulariesByLevel(level);
      
      if (response.success) {
        emit(VocabularyLoaded(
          words: response.data,
          message: response.message,
        ));
      } else {
        emit(VocabularyError(message: response.message));
      }
    } catch (e) {
      if (e is ApiError) {
        emit(VocabularyError(
          message: e.message,
          errorCode: e.errorCode,
        ));
      } else {
        emit(VocabularyError(
          message: 'Failed to load vocabularies by level: ${e.toString()}',
        ));
      }
    }
  }

  Future<void> searchVocabularies(String query) async {
    if (query.trim().isEmpty) {
      emit(const VocabularySearchLoaded(searchResults: [], query: ''));
      return;
    }

    try {
      emit(const VocabularySearchLoading());
      
      final response = await _repository.searchVocabularies(query);
      
      if (response.success) {
        emit(VocabularySearchLoaded(
          searchResults: response.data,
          query: query,
        ));
      } else {
        emit(VocabularyError(message: response.message));
      }
    } catch (e) {
      if (e is ApiError) {
        emit(VocabularyError(
          message: e.message,
          errorCode: e.errorCode,
        ));
      } else {
        emit(VocabularyError(
          message: 'Failed to search vocabularies: ${e.toString()}',
        ));
      }
    }
  }

  Future<void> loadWordDetail(int wordId) async {
    try {
      emit(const WordDetailLoading());
      
      final word = await _repository.getWordById(wordId);
      
      emit(WordDetailLoaded(word: word));
    } catch (e) {
      if (e is ApiError) {
        emit(VocabularyError(
          message: e.message,
          errorCode: e.errorCode,
        ));
      } else {
        emit(VocabularyError(
          message: 'Failed to load word detail: ${e.toString()}',
        ));
      }
    }
  }

  void clearError() {
    if (state is VocabularyError) {
      emit(const VocabularyInitial());
    }
  }

  void reset() {
    emit(const VocabularyInitial());
  }

  // Thêm các method mới cho SQLite
  Future<void> loadFavoriteVocabularies() async {
    if (_repository is! VocabularySqliteService) {
      emit(const VocabularyError(message: 'Favorite vocabularies not supported'));
      return;
    }

    try {
      emit(const VocabularyLoading());
      
      final response = await _sqliteService.getFavoriteVocabularies();
      
      if (response.success) {
        emit(VocabularyLoaded(
          words: response.data,
          message: response.message,
        ));
      } else {
        emit(VocabularyError(message: response.message));
      }
    } catch (e) {
      emit(VocabularyError(
        message: 'Failed to load favorite vocabularies: ${e.toString()}',
      ));
    }
  }

  Future<void> loadVocabulariesByTopic(String topic) async {
    if (_repository is! VocabularySqliteService) {
      emit(const VocabularyError(message: 'Topic vocabularies not supported'));
      return;
    }

    try {
      emit(const VocabularyLoading());
      
      final response = await _sqliteService.getVocabulariesByTopic(topic);
      
      if (response.success) {
        emit(VocabularyLoaded(
          words: response.data,
          message: response.message,
        ));
      } else {
        emit(VocabularyError(message: response.message));
      }
    } catch (e) {
      emit(VocabularyError(
        message: 'Failed to load vocabularies by topic: ${e.toString()}',
      ));
    }
  }

  Future<void> toggleFavorite(int wordId) async {
    if (_repository is! VocabularySqliteService) {
      emit(const VocabularyError(message: 'Toggle favorite not supported'));
      return;
    }

    try {
      await _sqliteService.toggleFavorite(wordId);
      
      // Reload current data to reflect changes
      if (state is VocabularyLoaded) {
        final currentState = state as VocabularyLoaded;
        final updatedWords = currentState.words.map((word) {
          if (word.id == wordId) {
            return word.copyWith(isFavorite: !word.isFavorite);
          }
          return word;
        }).toList();
        
        emit(VocabularyLoaded(
          words: updatedWords,
          message: currentState.message,
        ));
      }
    } catch (e) {
      emit(VocabularyError(
        message: 'Failed to toggle favorite: ${e.toString()}',
      ));
    }
  }

  Future<void> updateReviewData(int wordId) async {
    if (_repository is! VocabularySqliteService) {
      return;
    }

    try {
      await _sqliteService.updateReviewData(wordId);
    } catch (e) {
      logger.e('Failed to update review data: ${e.toString()}');
    }
  }

  Future<List<String>> getAvailableLevels() async {
    if (_repository is! VocabularySqliteService) {
      return [];
    }

    try {
      return await _sqliteService.getAvailableLevels();
    } catch (e) {
      return [];
    }
  }

  Future<List<String>> getAvailableTopics() async {
    if (_repository is! VocabularySqliteService) {
      return [];
    }

    try {
      return await _sqliteService.getAvailableTopics();
    } catch (e) {
      return [];
    }
  }
}
