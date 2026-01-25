import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../service/language_services.dart';

part 'language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  final LanguageServices _languageServices;
  LanguageCubit({required LanguageServices languageServices})
      : _languageServices = languageServices,
        super(const LanguageState()) {
    _initLanguage();
  }
  void _initLanguage() {
    final savedLanguage = _languageServices.getLanguageCode();
    if (savedLanguage.isNotEmpty) {
      emit(state.copyWith(languageCode: savedLanguage));
    }
  }
  void setLanguage(String languageCode) {
    _languageServices.setLanguageCode(languageCode);
    emit(state.copyWith(languageCode: languageCode));
  }

  String getLanguage() {
    return _languageServices.getLanguageCode();
  }

  void resetLanguage() {
    _languageServices.setLanguageCode('en');
    emit(const LanguageState());
  }

}