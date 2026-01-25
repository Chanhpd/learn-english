enum Language {
  german,
  english,
  spanish,
  french,
  italian,
  japanese,
  korean,
  russian,
  vietnamese,
  chinese,
}

extension LanguageExtension on Language {

  String get code {
    switch (this) {
      case Language.german:
        return 'de';
      case Language.english:
        return 'en';
      case Language.spanish:
        return 'es';
      case Language.french:
        return 'fr';
      case Language.italian:
        return 'it';
      case Language.japanese:
        return 'ja';
      case Language.korean:
        return 'ko';
      case Language.russian:
        return 'ru';
      case Language.vietnamese:
        return 'vi';
      case Language.chinese:
        return 'zh';
    }
  }

  String get displayName {
    switch (this) {
      case Language.german:
        return 'German';
      case Language.english:
        return 'English';
      case Language.spanish:
        return 'Spanish';
      case Language.french:
        return 'French';
      case Language.italian:
        return 'Italian';
      case Language.japanese:
        return 'Japanese';
      case Language.korean:
        return 'Korean';
      case Language.russian:
        return 'Russian';
      case Language.vietnamese:
        return 'Vietnamese';
      case Language.chinese:
        return 'Chinese';
    }
  }
}
