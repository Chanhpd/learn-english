/// Response model cho localized content từ API
class LocalizedContentResponse<T> {
  /// Content chính theo locale đã request
  final T content;

  /// Locale code của content được trả về
  /// Có thể khác với request nếu dùng fallback
  final String locale;

  /// Có phải là fallback locale không
  final bool isFallback;

  /// Danh sách locales có sẵn cho content này
  final List<String>? availableLocales;

  const LocalizedContentResponse({
    required this.content,
    required this.locale,
    this.isFallback = false,
    this.availableLocales,
  });

  Map<String, dynamic> toJson(Map<String, dynamic> Function(T) contentToJson) {
    return {
      'content': contentToJson(content),
      'locale': locale,
      'isFallback': isFallback,
      if (availableLocales != null) 'availableLocales': availableLocales,
    };
  }

  factory LocalizedContentResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) contentFromJson,
  ) {
    return LocalizedContentResponse(
      content: contentFromJson(json['content'] as Map<String, dynamic>),
      locale: json['locale'] as String,
      isFallback: json['isFallback'] as bool? ?? false,
      availableLocales: (json['availableLocales'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }
}

/// Response model cho multi-language content
/// Trả về content trong nhiều ngôn ngữ cùng lúc
class MultiLanguageContentResponse<T> {
  /// Map locale code -> content
  /// Ví dụ: {'en': englishContent, 'vi': vietnameseContent}
  final Map<String, T> contents;

  /// Locale mặc định (primary)
  final String primaryLocale;

  /// Metadata
  final DateTime? lastUpdated;
  final int? version;

  const MultiLanguageContentResponse({
    required this.contents,
    required this.primaryLocale,
    this.lastUpdated,
    this.version,
  });

  /// Lấy content theo locale, fallback sang primary nếu không có
  T getContent(String locale) {
    return contents[locale] ?? contents[primaryLocale]!;
  }

  /// Kiểm tra xem có content cho locale không
  bool hasLocale(String locale) {
    return contents.containsKey(locale);
  }

  /// Lấy danh sách locales có sẵn
  List<String> get availableLocales => contents.keys.toList();

  Map<String, dynamic> toJson(Map<String, dynamic> Function(T) contentToJson) {
    return {
      'contents': contents.map((key, value) => MapEntry(key, contentToJson(value))),
      'primaryLocale': primaryLocale,
      if (lastUpdated != null) 'lastUpdated': lastUpdated!.toIso8601String(),
      if (version != null) 'version': version,
    };
  }

  factory MultiLanguageContentResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) contentFromJson,
  ) {
    final contentsJson = json['contents'] as Map<String, dynamic>;
    final contents = contentsJson.map(
      (key, value) => MapEntry(key, contentFromJson(value as Map<String, dynamic>)),
    );

    return MultiLanguageContentResponse(
      contents: contents,
      primaryLocale: json['primaryLocale'] as String,
      lastUpdated: json['lastUpdated'] != null
          ? DateTime.parse(json['lastUpdated'] as String)
          : null,
      version: json['version'] as int?,
    );
  }
}

/// Response model cho localized string (đơn giản)
class LocalizedTextResponse {
  final Map<String, String> texts;
  final String primaryLocale;

  const LocalizedTextResponse({
    required this.texts,
    required this.primaryLocale,
  });

  String getText(String locale) {
    return texts[locale] ?? texts[primaryLocale] ?? '';
  }

  Map<String, dynamic> toJson() {
    return {
      'texts': texts,
      'primaryLocale': primaryLocale,
    };
  }

  factory LocalizedTextResponse.fromJson(Map<String, dynamic> json) {
    return LocalizedTextResponse(
      texts: Map<String, String>.from(json['texts'] as Map),
      primaryLocale: json['primaryLocale'] as String,
    );
  }
}

/// Response wrapper cho paginated localized content
class PaginatedLocalizedResponse<T> {
  final List<T> items;
  final String locale;
  final int total;
  final int page;
  final int pageSize;
  final bool hasMore;

  const PaginatedLocalizedResponse({
    required this.items,
    required this.locale,
    required this.total,
    required this.page,
    required this.pageSize,
    required this.hasMore,
  });

  Map<String, dynamic> toJson(Map<String, dynamic> Function(T) itemToJson) {
    return {
      'items': items.map(itemToJson).toList(),
      'locale': locale,
      'total': total,
      'page': page,
      'pageSize': pageSize,
      'hasMore': hasMore,
    };
  }

  factory PaginatedLocalizedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) itemFromJson,
  ) {
    return PaginatedLocalizedResponse(
      items: (json['items'] as List<dynamic>)
          .map((e) => itemFromJson(e as Map<String, dynamic>))
          .toList(),
      locale: json['locale'] as String,
      total: json['total'] as int,
      page: json['page'] as int,
      pageSize: json['pageSize'] as int,
      hasMore: json['hasMore'] as bool,
    );
  }
}
