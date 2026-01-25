/// Request model cho API khi cần gửi locale preferences
class LocalizedContentRequest {
  /// Locale code của người dùng hiện tại (primary)
  /// Ví dụ: 'en', 'vi', 'zh_CN'
  final String locale;

  /// Danh sách fallback locales nếu content chính không có
  /// Ví dụ: ['vi', 'en'] - ưu tiên tiếng Việt, fallback sang tiếng Anh
  final List<String>? fallbackLocales;

  /// Device locale để analytics
  final String? deviceLocale;

  const LocalizedContentRequest({
    required this.locale,
    this.fallbackLocales,
    this.deviceLocale,
  });

  Map<String, dynamic> toJson() {
    return {
      'locale': locale,
      if (fallbackLocales != null) 'fallbackLocales': fallbackLocales,
      if (deviceLocale != null) 'deviceLocale': deviceLocale,
    };
  }

  factory LocalizedContentRequest.fromJson(Map<String, dynamic> json) {
    return LocalizedContentRequest(
      locale: json['locale'] as String,
      fallbackLocales: (json['fallbackLocales'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      deviceLocale: json['deviceLocale'] as String?,
    );
  }
}

/// Request model cho vocabulary với localization
class VocabularyRequest extends LocalizedContentRequest {
  final int? topicId;
  final String? level;
  final int? limit;
  final int? offset;

  const VocabularyRequest({
    required super.locale,
    super.fallbackLocales,
    super.deviceLocale,
    this.topicId,
    this.level,
    this.limit,
    this.offset,
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      if (topicId != null) 'topicId': topicId,
      if (level != null) 'level': level,
      if (limit != null) 'limit': limit,
      if (offset != null) 'offset': offset,
    };
  }

  factory VocabularyRequest.fromJson(Map<String, dynamic> json) {
    return VocabularyRequest(
      locale: json['locale'] as String,
      fallbackLocales: (json['fallbackLocales'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      deviceLocale: json['deviceLocale'] as String?,
      topicId: json['topicId'] as int?,
      level: json['level'] as String?,
      limit: json['limit'] as int?,
      offset: json['offset'] as int?,
    );
  }
}

/// Request model cho user preferences với language settings
class UserPreferencesRequest {
  final String userId;
  final String preferredLocale;
  final List<String>? learningLanguages;
  final String? uiLanguage;

  const UserPreferencesRequest({
    required this.userId,
    required this.preferredLocale,
    this.learningLanguages,
    this.uiLanguage,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'preferredLocale': preferredLocale,
      if (learningLanguages != null) 'learningLanguages': learningLanguages,
      if (uiLanguage != null) 'uiLanguage': uiLanguage,
    };
  }

  factory UserPreferencesRequest.fromJson(Map<String, dynamic> json) {
    return UserPreferencesRequest(
      userId: json['userId'] as String,
      preferredLocale: json['preferredLocale'] as String,
      learningLanguages: (json['learningLanguages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      uiLanguage: json['uiLanguage'] as String?,
    );
  }
}
