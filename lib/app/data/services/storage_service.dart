import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:srms/app/core/constants/app_constants.dart';
import 'package:srms/app/core/utils/logger.dart';

/// Service for handling local storage operations
class StorageService {
  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );

  static SharedPreferences? _prefs;

  /// Initialize the storage service
  static Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      AppLogger.info('Storage service initialized');
    } catch (e) {
      AppLogger.error('Failed to initialize storage service', e);
      rethrow;
    }
  }

  /// Save authentication token securely
  static Future<void> saveToken(String token) async {
    try {
      await _secureStorage.write(key: AppConstants.tokenKey, value: token);
      AppLogger.debug('Token saved successfully');
    } catch (e) {
      AppLogger.error('Failed to save token', e);
      rethrow;
    }
  }

  /// Get authentication token
  static Future<String?> getToken() async {
    try {
      final token = await _secureStorage.read(key: AppConstants.tokenKey);
      return token;
    } catch (e) {
      AppLogger.error('Failed to get token', e);
      return null;
    }
  }

  /// Remove authentication token
  static Future<void> removeToken() async {
    try {
      await _secureStorage.delete(key: AppConstants.tokenKey);
      AppLogger.debug('Token removed successfully');
    } catch (e) {
      AppLogger.error('Failed to remove token', e);
    }
  }

  /// Save refresh token securely
  static Future<void> saveRefreshToken(String refreshToken) async {
    try {
      await _secureStorage.write(
        key: AppConstants.refreshTokenKey,
        value: refreshToken,
      );
      AppLogger.debug('Refresh token saved successfully');
    } catch (e) {
      AppLogger.error('Failed to save refresh token', e);
      rethrow;
    }
  }

  /// Get refresh token
  static Future<String?> getRefreshToken() async {
    try {
      final refreshToken = await _secureStorage.read(
        key: AppConstants.refreshTokenKey,
      );
      return refreshToken;
    } catch (e) {
      AppLogger.error('Failed to get refresh token', e);
      return null;
    }
  }

  /// Save user data
  static Future<void> saveUserData(Map<String, dynamic> userData) async {
    try {
      if (_prefs == null) await init();
      final userDataString = json.encode(userData);
      await _prefs!.setString(AppConstants.userDataKey, userDataString);
      AppLogger.debug('User data saved successfully');
    } catch (e) {
      AppLogger.error('Failed to save user data', e);
      rethrow;
    }
  }

  /// Get user data
  static Future<Map<String, dynamic>?> getUserData() async {
    try {
      if (_prefs == null) await init();
      final userDataString = _prefs!.getString(AppConstants.userDataKey);
      if (userDataString != null) {
        return json.decode(userDataString) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      AppLogger.error('Failed to get user data', e);
      return null;
    }
  }

  /// Clear all stored data
  static Future<void> clearAll() async {
    try {
      await _secureStorage.deleteAll();
      if (_prefs == null) await init();
      await _prefs!.clear();
      AppLogger.info('All storage cleared successfully');
    } catch (e) {
      AppLogger.error('Failed to clear storage', e);
    }
  }

  /// Save a string value
  static Future<void> saveString(String key, String value) async {
    try {
      if (_prefs == null) await init();
      await _prefs!.setString(key, value);
    } catch (e) {
      AppLogger.error('Failed to save string: $key', e);
    }
  }

  /// Get a string value
  static Future<String?> getString(String key) async {
    try {
      if (_prefs == null) await init();
      return _prefs!.getString(key);
    } catch (e) {
      AppLogger.error('Failed to get string: $key', e);
      return null;
    }
  }

  /// Save a boolean value
  static Future<void> saveBool(String key, bool value) async {
    try {
      if (_prefs == null) await init();
      await _prefs!.setBool(key, value);
    } catch (e) {
      AppLogger.error('Failed to save bool: $key', e);
    }
  }

  /// Get a boolean value
  static Future<bool> getBool(String key, {bool defaultValue = false}) async {
    try {
      if (_prefs == null) await init();
      return _prefs!.getBool(key) ?? defaultValue;
    } catch (e) {
      AppLogger.error('Failed to get bool: $key', e);
      return defaultValue;
    }
  }
}
