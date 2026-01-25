import '../../core/utils/result.dart';
import '../entities/word.dart';

abstract class WordRepository {
  Future<Result<List<WordEntity>>> getWords();
}
