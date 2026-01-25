import 'package:flutter/material.dart';
import 'localization_manager.dart';

/// Class chứa danh sách các Locale được support
/// DEPRECATED: Nên sử dụng LocalizationManager thay vì class này
/// Class này được giữ lại để backward compatibility
class L10n {
  /// Danh sách tất cả các locales được support
  /// Lấy từ LocalizationManager để đảm bảo consistency
  static List<Locale> get all {
    return LocalizationManager().supportedLocales;
  }

  /// Kiểm tra xem một locale có được support không
  static bool isSupported(Locale locale) {
    return LocalizationManager().findByLocale(locale) != null;
  }

  /// Lấy locale mặc định
  static Locale get defaultLocale {
    return Locale(LocalizationManager().defaultLanguage.code);
  }

  /// Lấy danh sách language codes
  static List<String> get languageCodes {
    return LocalizationManager()
        .activeLanguages
        .map((lang) => lang.code)
        .toList();
  }
}