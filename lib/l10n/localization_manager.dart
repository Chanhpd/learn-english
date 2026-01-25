import 'package:flutter/material.dart';
import '../models/entities/language_config.dart';

/// Manager quản lý cấu hình localization cho toàn bộ app
/// Singleton pattern để đảm bảo chỉ có 1 instance duy nhất
class LocalizationManager {
  static final LocalizationManager _instance = LocalizationManager._internal();
  factory LocalizationManager() => _instance;
  LocalizationManager._internal();

  /// Danh sách tất cả ngôn ngữ được support trong app
  /// Được sắp xếp theo sortOrder
  /// Chỉ giữ lại 4 ngôn ngữ: English, Vietnamese, Chinese, Japanese
  static final List<LanguageConfig> supportedLanguages = [
    // English - Tiếng Anh (mặc định)
    const LanguageConfig(
      code: 'en',
      name: 'English',
      nativeName: 'English',
      flag: '🇺🇸',
      isRTL: false,
      isActive: true,
      sortOrder: 1,
    ),

    // Vietnamese - Tiếng Việt
    const LanguageConfig(
      code: 'vi',
      name: 'Vietnamese',
      nativeName: 'Tiếng Việt',
      flag: '🇻🇳',
      isRTL: false,
      isActive: true,
      sortOrder: 2,
    ),

    // Chinese (Simplified) - 简体中文
    const LanguageConfig(
      code: 'zh',
      name: 'Chinese (Simplified)',
      nativeName: '简体中文',
      flag: '🇨🇳',
      isRTL: false,
      isActive: true,
      apiCode: 'zh_CN',
      sortOrder: 3,
    ),

    // Japanese - 日本語
    const LanguageConfig(
      code: 'ja',
      name: 'Japanese',
      nativeName: '日本語',
      flag: '🇯🇵',
      isRTL: false,
      isActive: true,
      sortOrder: 4,
    ),
  ];

  /// Lấy danh sách ngôn ngữ đang active
  List<LanguageConfig> get activeLanguages {
    return supportedLanguages
        .where((lang) => lang.isActive)
        .toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }

  /// Lấy danh sách tất cả ngôn ngữ
  List<LanguageConfig> get allLanguages {
    return List.from(supportedLanguages)
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }

  /// Lấy danh sách Flutter Locale từ active languages
  List<Locale> get supportedLocales {
    return activeLanguages.map((lang) {
      if (lang.countryCode != null) {
        return Locale(lang.languageCode, lang.countryCode);
      }
      return Locale(lang.code);
    }).toList();
  }

  /// Tìm LanguageConfig theo code
  LanguageConfig? findByCode(String code) {
    try {
      return supportedLanguages.firstWhere(
        (lang) => lang.code == code || lang.apiCode == code,
      );
    } catch (e) {
      return null;
    }
  }

  /// Tìm LanguageConfig theo Flutter Locale
  LanguageConfig? findByLocale(Locale locale) {
    // Try exact match first (with country code)
    if (locale.countryCode != null) {
      final exactMatch = supportedLanguages.where((lang) {
        return lang.languageCode == locale.languageCode &&
            lang.countryCode == locale.countryCode;
      }).firstOrNull;
      if (exactMatch != null) return exactMatch;
    }

    // Fallback to language code only
    return supportedLanguages.where((lang) {
      return lang.languageCode == locale.languageCode;
    }).firstOrNull;
  }

  /// Lấy language config mặc định (English)
  LanguageConfig get defaultLanguage {
    return supportedLanguages.firstWhere(
      (lang) => lang.code == 'en',
      orElse: () => supportedLanguages.first,
    );
  }

  /// Kiểm tra xem một locale code có được support không
  bool isSupported(String code) {
    return findByCode(code) != null;
  }

  /// Lấy API locale code từ Flutter locale code
  /// Dùng khi gọi API để đảm bảo backend hiểu đúng locale
  String getApiLocaleCode(String flutterCode) {
    final config = findByCode(flutterCode);
    return config?.apiLocaleCode ?? flutterCode;
  }

  /// Lấy Flutter locale code từ API locale code
  String getFlutterLocaleCode(String apiCode) {
    final config = supportedLanguages.where((lang) {
      return lang.apiCode == apiCode || lang.code == apiCode;
    }).firstOrNull;
    return config?.code ?? apiCode;
  }

  /// Lấy danh sách locale codes cho API query parameters
  /// Format: ['en', 'vi', 'zh_CN', ...]
  List<String> getApiLocaleCodes() {
    return activeLanguages.map((lang) => lang.apiLocaleCode).toList();
  }

  /// Tạo map locale code -> native name để hiển thị UI
  Map<String, String> getLocaleDisplayNames() {
    return Map.fromEntries(
      supportedLanguages.map((lang) => MapEntry(lang.code, lang.nativeName)),
    );
  }
}
