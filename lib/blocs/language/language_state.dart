part of 'language_cubit.dart';

class LanguageState extends Equatable {
  final String languageCode;
  const LanguageState({this.languageCode = 'en'});

  @override
  List<Object> get props => [languageCode];

  LanguageState copyWith({String? languageCode}) {
    return LanguageState(languageCode: languageCode ?? this.languageCode);
  }
}