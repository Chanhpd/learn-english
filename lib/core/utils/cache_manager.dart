import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/logger.dart';


abstract class CacheManager {
  Future<void> init();
  Future<void> store<T>(String key, T data, {Duration? expiry});
  Future<T?> retrieve<T>(String key);
  Future<bool> isExpired(String key);
  Future<void> delete(String key);
  Future<void> clear();
}

class HiveCacheManager implements CacheManager {
  late Box _cacheBox;
  late Box _metadataBox;

  static const String _cacheBoxName = 'app_cache';
  static const String _metadataBoxName = 'cache_metadata';

  @override
  Future<void> init() async {
    await Hive.initFlutter();
    _cacheBox = await Hive.openBox(_cacheBoxName);
    _metadataBox = await Hive.openBox(_metadataBoxName);
  }

  @override
  Future<void> store<T>(String key, T data, {Duration? expiry}) async {
    try {
      await _cacheBox.put(key, data);

      if (expiry != null) {
        final expiryTime = DateTime.now().add(expiry).millisecondsSinceEpoch;
        await _metadataBox.put('${key}_expiry', expiryTime);
      }
    } catch (e) {
      throw CacheException('Failed to store data: $e');
    }
  }

  @override
  Future<T?> retrieve<T>(String key) async {
    try {
      // Check if expired
      if (await isExpired(key)) {
        await delete(key);
        return null;
      }

      final dynamic value = _cacheBox.get(key);

      if (value == null) {
        return null;
      }

      if (value is T) {
        return value;
      } else {
        logger.w(
          'Cache type mismatch for key "$key": expected $T but got ${value.runtimeType}',
        );
        await delete(key);
        return null;
      }
    } catch (e) {
      logger.e('Unexpected error retrieving cache for key "$key": $e');
      return null;
    }
  }

  @override
  Future<bool> isExpired(String key) async {
    try {
      final expiryTime = _metadataBox.get('${key}_expiry') as int?;
      if (expiryTime == null) return false;

      return DateTime.now().millisecondsSinceEpoch > expiryTime;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> delete(String key) async {
    try {
      await _cacheBox.delete(key);
      await _metadataBox.delete('${key}_expiry');
    } catch (e) {
      throw CacheException('Failed to delete data: $e');
    }
  }

  @override
  Future<void> clear() async {
    try {
      await _cacheBox.clear();
      await _metadataBox.clear();
    } catch (e) {
      throw CacheException('Failed to clear cache: $e');
    }
  }
}

class SharedPreferencesCache implements CacheManager {
  late SharedPreferences _prefs;

  @override
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  @override
  Future<void> store<T>(String key, T data, {Duration? expiry}) async {
    try {
      final jsonString = jsonEncode(data);
      await _prefs.setString(key, jsonString);

      if (expiry != null) {
        final expiryTime = DateTime.now().add(expiry).millisecondsSinceEpoch;
        await _prefs.setInt('${key}_expiry', expiryTime);
      }
    } catch (e) {
      throw CacheException('Failed to store data: $e');
    }
  }

  @override
  Future<T?> retrieve<T>(String key) async {
    try {
      if (await isExpired(key)) {
        await delete(key);
        return null;
      }

      final jsonString = _prefs.getString(key);
      if (jsonString == null) return null;

      final dynamic decodedValue = jsonDecode(jsonString);

      if (decodedValue is T) {
        return decodedValue;
      } else {
        logger.w(
          'Cache type mismatch for key "$key": expected $T but got ${decodedValue.runtimeType}',
        );
        await delete(key);
        return null;
      }
    } catch (e) {
      logger.e('Unexpected error retrieving cache for key "$key": $e');
      return null;
    }
  }

  @override
  Future<bool> isExpired(String key) async {
    try {
      final expiryTime = _prefs.getInt('${key}_expiry');
      if (expiryTime == null) return false;

      return DateTime.now().millisecondsSinceEpoch > expiryTime;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> delete(String key) async {
    try {
      await _prefs.remove(key);
      await _prefs.remove('${key}_expiry');
    } catch (e) {
      throw CacheException('Failed to delete data: $e');
    }
  }

  @override
  Future<void> clear() async {
    try {
      await _prefs.clear();
    } catch (e) {
      throw CacheException('Failed to clear cache: $e');
    }
  }
}

class CacheException implements Exception {
  final String message;

  const CacheException(this.message);

  @override
  String toString() => 'CacheException: $message';
}

// Cache strategy enum
enum CacheStrategy {
  cacheFirst, // Try cache first, then network
  networkFirst, // Try network first, then cache
  networkOnly, // Network only
  cacheOnly, // Cache only
}

// Cache configuration
class CacheConfig {
  final Duration defaultExpiry;
  final int maxCacheSize;
  final CacheStrategy defaultStrategy;

  const CacheConfig({
    this.defaultExpiry = const Duration(hours: 1),
    this.maxCacheSize = 100, // MB
    this.defaultStrategy = CacheStrategy.cacheFirst,
  });
}
