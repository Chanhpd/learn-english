import 'dart:async';
import 'package:bloc/bloc.dart';

import 'app_state.dart';
import 'language/language_cubit.dart';

class AppCubit extends Cubit<AppState> {
  final LanguageCubit languageCubit;
  late StreamSubscription _languageSubscription;

  AppCubit(this.languageCubit) : super(AppState(languageState: languageCubit.state)) {
    // Listen to language changes
    _languageSubscription = languageCubit.stream.listen((languageState) {
      emit(state.copyWith(languageState: languageState));
    });
  }

  void changeLanguage(String languageCode) {
    languageCubit.setLanguage(languageCode);
  }

  @override
  Future<void> close() {
    _languageSubscription.cancel();
    return super.close();
  }
}