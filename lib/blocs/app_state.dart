import 'package:equatable/equatable.dart';

import 'language/language_cubit.dart';

class AppState extends Equatable {
  final LanguageState languageState;

  const AppState({
    this.languageState = const LanguageState(),
  });

  AppState copyWith({
    LanguageState? languageState,
  }) {
    return AppState(
      languageState: languageState ?? this.languageState,
    );
  }

  @override
  List<Object?> get props => [languageState];
}