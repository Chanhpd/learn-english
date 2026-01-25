import 'package:shared_preferences/shared_preferences.dart';

class LanguageServices {
  final SharedPreferences _sharedPrefServices;

  LanguageServices({required SharedPreferences sharedPrefServices})
    : _sharedPrefServices = sharedPrefServices;

  String getLanguageCode() {
    return _sharedPrefServices.getString('language_code') ?? 'en';
  }

  void setLanguageCode(String languageCode) {
    _sharedPrefServices.setString('language_code', languageCode);
  }
}
