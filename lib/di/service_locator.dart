import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:dio/dio.dart';

import '../core/utils/cache_manager.dart';
import '../service/language_services.dart';
import '../service/auth_service.dart';
import '../service/storage_service.dart';
import '../service/exam_score_service.dart';
import '../service/learning_history_service.dart';
import '../service/password_service.dart';
import '../service/remote_config_service.dart';
import '../service/flashcard_storage_service.dart';
import '../blocs/language/language_cubit.dart';
import '../blocs/app_cubit.dart';
import '../ui/pages/chat/bloc/chat_cubit.dart';
import '../ui/pages/vocabulary/vocabulary_cubit.dart' as legacy_vocab;
import '../repositories/vocabulary_repository.dart';
import '../repositories/auth_repository.dart';
import '../repositories/auth_repository_impl.dart';
import '../repositories/category_repository.dart';
import '../repositories/category_repository_impl.dart';
import '../service/vocabulary_sqlite_service.dart';
import '../service/category_api_service.dart';
import '../service/story_remote_data_source.dart';
import '../ui/pages/home/bloc/home_cubit.dart';
import '../ui/pages/learning/learning_cubit.dart';
import '../ui/pages/profile/bloc/profile_cubit.dart';
import '../ui/pages/vocabulary/vocabulary_level/bloc/vocabulary_level_cubit.dart';
import '../repositories/story_repository.dart';
import '../repositories/story_repository_impl.dart';
import '../blocs/story/story_cubit.dart';
import '../blocs/story/story_detail_cubit.dart';
import '../service/user_progress_service.dart';
import '../repositories/user_progress_repository.dart';
import '../repositories/user_progress_repository_impl.dart';
import '../blocs/progress/progress_cubit.dart';
import '../blocs/saved_vocabulary/saved_vocabulary_cubit.dart';
import '../service/chat_api_service.dart';
import '../repositories/chat_repository.dart';
import '../repositories/chat_repository_impl.dart';

final getIt = GetIt.instance;

Future<void> setUpLocator() async {
  // Register SharedPreferences first (async because it needs to be awaited)
  getIt.registerSingletonAsync<SharedPreferences>(
    () async => await SharedPreferences.getInstance(),
  );

  // Wait for SharedPreferences to be ready before registering dependent services
  await getIt.isReady<SharedPreferences>();

  // app services (async because it depends on SharedPreferences)
  getIt.registerSingletonAsync<LanguageServices>(
    () async =>
        LanguageServices(sharedPrefServices: getIt<SharedPreferences>()),
  );

  // Register StorageService (depends on SharedPreferences)
  getIt.registerSingleton<StorageService>(
    StorageService(getIt<SharedPreferences>()),
  );

  // Register ExamScoreService (depends on SharedPreferences)
  getIt.registerSingleton<ExamScoreService>(
    ExamScoreService(getIt<SharedPreferences>()),
  );

  // Register LearningHistoryService (depends on SharedPreferences)
  getIt.registerSingleton<LearningHistoryService>(
    LearningHistoryService(getIt<SharedPreferences>()),
  );

  // Register FlashcardStorageService (depends on SharedPreferences)
  getIt.registerSingleton<FlashcardStorageService>(
    FlashcardStorageService(getIt<SharedPreferences>()),
  );

  // Register RemoteConfigService
  getIt.registerSingletonAsync<RemoteConfigService>(() async {
    final remoteConfig = FirebaseRemoteConfig.instance;
    final service = RemoteConfigService(remoteConfig);
    await service.initialize();
    return service;
  });

  // Register Dio for API calls
  getIt.registerLazySingleton<Dio>(() => Dio());

  // Wait for all async dependencies to be ready
  await getIt.allReady();

  // Register AuthService
  getIt.registerLazySingleton<AuthService>(() => AuthService());

  // Register AuthRepository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authService: getIt<AuthService>(),
      storageService: getIt<StorageService>(),
    ),
  );

  // Register CategoryApiService
  getIt.registerLazySingleton<CategoryApiService>(() => CategoryApiService());

  // Register CategoryRepository
  getIt.registerLazySingleton<CategoryRepository>(
    () => CategoryRepositoryImpl(apiService: getIt<CategoryApiService>()),
  );

  // Register repositories and services
  getIt.registerLazySingleton<VocabularyRepository>(
    () => VocabularySqliteService(),
  );

  // Register Story services and repository
  getIt.registerLazySingleton<StoryRemoteDataSource>(
    () => StoryRemoteDataSource(),
  );

  getIt.registerLazySingleton<StoryRepository>(
    () => StoryRepositoryImpl(remoteDataSource: getIt<StoryRemoteDataSource>()),
  );

  // Register User Progress services and repository
  getIt.registerLazySingleton<UserProgressService>(() => UserProgressService());

  getIt.registerLazySingleton<UserProgressRepository>(
    () => UserProgressRepositoryImpl(
      progressService: getIt<UserProgressService>(),
      storageService: getIt<StorageService>(),
    ),
  );

  // Register Chat services and repository
  getIt.registerLazySingleton<ChatApiService>(() => ChatApiService());

  getIt.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(chatApiService: getIt<ChatApiService>()),
  );

  getIt.registerLazySingleton<PasswordService>(
    () => PasswordService(
      baseUrl: 'http://your-domain.com/api',
      // Update this with your actual API URL
      storageService: getIt<StorageService>(),
    ),
  );

  // Register cubits synchronously after dependencies are ready
  getIt.registerSingleton<LanguageCubit>(
    LanguageCubit(languageServices: getIt<LanguageServices>()),
  );

  getIt.registerSingleton<AppCubit>(AppCubit(getIt<LanguageCubit>()));

  // Register page-specific cubits
  // HomeCubit - uses StreakApiService if available, fallback to local storage
  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(
      storageService: getIt<StorageService>(),
      // streakApiService: getIt<StreakApiService>(), // Uncomment when API is ready
    ),
  );

  getIt.registerFactory<LearningCubit>(() => LearningCubit());

  getIt.registerFactory<legacy_vocab.VocabularyCubit>(
    () =>
        legacy_vocab.VocabularyCubit(repository: getIt<VocabularyRepository>()),
  );

  // VocabularyLevelCubit - No longer needs repository (uses hardcoded levels)
  getIt.registerFactory<VocabularyLevelCubit>(() => VocabularyLevelCubit());

  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(getIt<AuthRepository>()),
  );

  // Register Story Cubits
  getIt.registerFactory<StoryCubit>(
    () => StoryCubit(repository: getIt<StoryRepository>()),
  );

  getIt.registerFactory<StoryDetailCubit>(
    () => StoryDetailCubit(repository: getIt<StoryRepository>()),
  );

  // Register Progress Cubits
  getIt.registerFactory<ProgressCubit>(
    () => ProgressCubit(progressRepository: getIt<UserProgressRepository>()),
  );

  getIt.registerFactory<SavedVocabularyCubit>(
    () => SavedVocabularyCubit(
      progressRepository: getIt<UserProgressRepository>(),
    ),
  );

  // Register Chat Cubit (with optional token from AuthRepository)
  getIt.registerFactoryParam<ChatCubit, String?, void>(
    (token, _) => ChatCubit(
      repository: getIt<ChatRepository>(),
      token: token ?? getIt<AuthRepository>().getToken(),
    ),
  );





  // === CACHE MANAGER SETUP ===

  // Initialize and register HiveCacheManager
  final cacheManager = HiveCacheManager();
  await cacheManager.init();
  getIt.registerLazySingleton<CacheManager>(() => cacheManager);
}
