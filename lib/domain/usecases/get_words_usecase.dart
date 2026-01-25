import '../../core/utils/result.dart';
import '../../utils/logger.dart';
import '../entities/word.dart';
import '../repositories/word_repository.dart';
import 'base_usecase.dart';

class GetWordsUseCase implements UseCaseNoParams<List<WordEntity>> {
  final WordRepository repository;

  const GetWordsUseCase(this.repository);

  @override
  Future<Result<List<WordEntity>>> call() async {
    logger.useCase('GetWordsUseCase: Starting to fetch words');

    final result = await repository.getWords();

    result.when(
      onSuccess:
          (words) => logger.useCase(
            'GetWordsUseCase: Successfully returned ${words.length} words',
          ),
      onFailure:
          (failure) => logger.useCase(
            'GetWordsUseCase: Failed with ${failure.runtimeType}: ${failure.message}',
          ),
    );

    return result;
  }
}
