import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

import '../utils/logger.dart';

class RemoteConfigService {
  final FirebaseRemoteConfig _remoteConfig;

  RemoteConfigService(this._remoteConfig);

  /// Initialize Remote Config with default values and fetch from server
  Future<void> initialize() async {
    try {
      // Set default values (fallback nếu không fetch được từ server)
      await _remoteConfig.setDefaults({
        'base_url': 'https://chinese-backend-r70u.onrender.com',
        'ip_api_url': 'http://34.87.90.240/',
      });

      // Configure fetch settings
      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: kDebugMode
              ? const Duration(minutes: 1) // Debug mode: fetch mỗi phút
              : const Duration(hours: 1), // Release mode: fetch mỗi giờ
        ),
      );

      // Fetch and activate values from Firebase
      await _remoteConfig.fetchAndActivate();

      logger.i('✅ Remote Config initialized successfully');
      logger.i('📡 Base URL: $baseUrl');
      logger.i('📡 IP API URL: $ipApiUrl');
    } catch (e) {
      logger.i('❌ Remote Config initialization failed: $e');
      // Không throw error, vì đã có default values
    }
  }

  /// Force fetch latest values from server
  Future<void> fetchAndActivate() async {
    try {
      final activated = await _remoteConfig.fetchAndActivate();
      if (activated) {
        logger.i('✅ Remote Config updated successfully');
        logger.i('📡 New Base URL: $baseUrl');
        logger.i('📡 New IP API URL: $ipApiUrl');
      }
    } catch (e) {
      logger.i('❌ Remote Config fetch failed: $e');
    }
  }

  /// Get base URL for main backend
  String get baseUrl => _remoteConfig.getString('base_url');

  /// Get IP API URL for local/development server
  String get ipApiUrl => _remoteConfig.getString('ip_api_url');

  /// Get any string value by key
  String getString(String key) => _remoteConfig.getString(key);

  /// Get any bool value by key
  bool getBool(String key) => _remoteConfig.getBool(key);

  /// Get any int value by key
  int getInt(String key) => _remoteConfig.getInt(key);

  /// Get any double value by key
  double getDouble(String key) => _remoteConfig.getDouble(key);
}
