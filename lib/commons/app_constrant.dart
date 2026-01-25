import '../di/service_locator.dart';
import '../service/remote_config_service.dart';

class AppConstant {
  // Get values from Firebase Remote Config
  // Fallback to hardcoded values if Remote Config is not initialized
  static String get ipApiUrl {
    try {
      return getIt<RemoteConfigService>().ipApiUrl;
    } catch (e) {
      return 'http://34.87.90.240:8000/'; // Added port 8000
    }
  }
  // static String get ipApiUrl {
  //   // Local: 'http://192.168.1.118:8000/' http://192.168.101.118/
  //   // Remote: 'http://34.87.90.240/'
  //   return 'http://192.168.101.118:8000/'; // Dùng server remote
  // }
  static String get baseUrl {
    try {
      return getIt<RemoteConfigService>().baseUrl;
    } catch (e) {
      // Fallback value if Remote Config not ready
      return 'https://chinese-backend-r70u.onrender.com';
    }
  }

  /// Category IDs
  /// Parent category ID cho HSK levels
}
