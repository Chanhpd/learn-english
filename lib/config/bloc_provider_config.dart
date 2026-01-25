import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/app_cubit.dart';
import '../blocs/language/language_cubit.dart';
import '../repositories/category_repository.dart';
import '../ui/pages/home/bloc/home_cubit.dart';
import '../ui/pages/learning/learning_cubit.dart';
import '../di/service_locator.dart';
import '../ui/pages/vocabulary/vocabulary_cubit.dart' as legacy_vocab;
import '../ui/pages/vocabulary/vocabulary_detail_list/bloc/vocabulary_detail_list_cubit.dart';

Widget buildBlocProviders({required Widget child}) {
  return MultiBlocProvider(
    providers: [
      BlocProvider.value(value: getIt<AppCubit>()),
      BlocProvider.value(value: getIt<LanguageCubit>()),
      BlocProvider(create: (_) => getIt<HomeCubit>()),
      BlocProvider(create: (_) => getIt<LearningCubit>()),
      BlocProvider(create: (_) => getIt<legacy_vocab.VocabularyCubit>()),
      BlocProvider(
        create: (context) => VocabularyDetailListCubit(
          categoryRepository: getIt<CategoryRepository>(),
        ),
      ),
    ],
    child: child,
  );
}
