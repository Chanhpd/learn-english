import 'package:equatable/equatable.dart';

/// Model định nghĩa cấu hình ngôn ngữ trong app
/// Được sử dụng để:
/// - Hiển thị danh sách ngôn ngữ trong UI
/// - Mapping với Flutter Locale
/// - Gửi locale code cho API backend
/// - Quản lý metadata của từng ngôn ngữ
class LanguageConfig extends Equatable {
  /// Mã ngôn ngữ ISO 639-1 (2 ký tự) hoặc BCP 47
  /// Ví dụ: 'en', 'vi', 'zh-CN', 'zh-TW'
  final String code;

  /// Tên ngôn ngữ bằng tiếng Anh
  /// Ví dụ: 'English', 'Vietnamese', 'Chinese'
  final String name;

  /// Tên ngôn ngữ bằng chính ngôn ngữ đó (native name)
  /// Ví dụ: 'English', 'Tiếng Việt', '中文'
  final String nativeName;

  /// Emoji cờ quốc gia đại diện
  /// Ví dụ: '🇺🇸', '🇻🇳', '🇨🇳'
  final String flag;

  /// Ngôn ngữ có viết từ phải sang trái không (Right-to-Left)
  /// true cho Arabic, Hebrew, Persian, etc.
  final bool isRTL;

  /// Ngôn ngữ có đang được kích hoạt trong app không
  /// Cho phép enable/disable ngôn ngữ mà không xóa config
  final bool isActive;

  /// Mã ngôn ngữ cho API backend (có thể khác với Flutter locale code)
  /// Ví dụ: API dùng 'zh_CN' trong khi Flutter dùng 'zh-CN'
  final String? apiCode;

  /// Thứ tự sắp xếp trong danh sách ngôn ngữ
  final int sortOrder;

  const LanguageConfig({
    required this.code,
    required this.name,
    required this.nativeName,
    required this.flag,
    this.isRTL = false,
    this.isActive = true,
    this.apiCode,
    this.sortOrder = 0,
  });

  /// Lấy mã ngôn ngữ để gửi cho API
  /// Ưu tiên apiCode nếu có, không thì dùng code
  String get apiLocaleCode => apiCode ?? code;

  /// Lấy language code (phần trước dấu '-' hoặc '_')
  /// Ví dụ: 'zh-CN' -> 'zh', 'en' -> 'en'
  String get languageCode {
    if (code.contains('-')) {
      return code.split('-').first;
    } else if (code.contains('_')) {
      return code.split('_').first;
    }
    return code;
  }

  /// Lấy country code (phần sau dấu '-' hoặc '_')
  /// Ví dụ: 'zh-CN' -> 'CN', 'en' -> null
  String? get countryCode {
    if (code.contains('-')) {
      return code.split('-').last;
    } else if (code.contains('_')) {
      return code.split('_').last;
    }
    return null;
  }

  /// Copy với các giá trị mới
  LanguageConfig copyWith({
    String? code,
    String? name,
    String? nativeName,
    String? flag,
    bool? isRTL,
    bool? isActive,
    String? apiCode,
    int? sortOrder,
  }) {
    return LanguageConfig(
      code: code ?? this.code,
      name: name ?? this.name,
      nativeName: nativeName ?? this.nativeName,
      flag: flag ?? this.flag,
      isRTL: isRTL ?? this.isRTL,
      isActive: isActive ?? this.isActive,
      apiCode: apiCode ?? this.apiCode,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  /// Convert to JSON cho API
  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'nativeName': nativeName,
      'flag': flag,
      'isRTL': isRTL,
      'isActive': isActive,
      'apiCode': apiCode,
      'sortOrder': sortOrder,
    };
  }

  /// Create from JSON
  factory LanguageConfig.fromJson(Map<String, dynamic> json) {
    return LanguageConfig(
      code: json['code'] as String,
      name: json['name'] as String,
      nativeName: json['nativeName'] as String,
      flag: json['flag'] as String,
      isRTL: json['isRTL'] as bool? ?? false,
      isActive: json['isActive'] as bool? ?? true,
      apiCode: json['apiCode'] as String?,
      sortOrder: json['sortOrder'] as int? ?? 0,
    );
  }

  @override
  List<Object?> get props => [
        code,
        name,
        nativeName,
        flag,
        isRTL,
        isActive,
        apiCode,
        sortOrder,
      ];

  @override
  String toString() {
    return 'LanguageConfig(code: $code, name: $name, nativeName: $nativeName)';
  }
}
