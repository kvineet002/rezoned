import 'package:shared_preferences/shared_preferences.dart';
import '../utils/logger.dart';
import 'dart:convert';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  late SharedPreferences _preferences;

  factory StorageService() {
    return _instance;
  }

  StorageService._internal();

  Future<void> initialize() async {
    try {
      _preferences = await SharedPreferences.getInstance();
      Logger.info('Storage initialized');
    } catch (e) {
      Logger.error('Error initializing storage', e);
    }
  }

  Future<void> saveString(String key, String value) async {
    try {
      await _preferences.setString(key, value);
    } catch (e) {
      Logger.error('Error saving string to storage', e);
    }
  }

  String? getString(String key) {
    try {
      return _preferences.getString(key);
    } catch (e) {
      Logger.error('Error getting string from storage', e);
      return null;
    }
  }

  Future<void> saveInt(String key, int value) async {
    try {
      await _preferences.setInt(key, value);
    } catch (e) {
      Logger.error('Error saving int to storage', e);
    }
  }

  int? getInt(String key) {
    try {
      return _preferences.getInt(key);
    } catch (e) {
      Logger.error('Error getting int from storage', e);
      return null;
    }
  }

  // Auth-specific methods
  Future<void> saveToken(String token) async {
    try {
      await _preferences.setString('jwt_token', token);
    } catch (e) {
      Logger.error('Error saving token', e);
    }
  }

  String? getToken() {
    try {
      return _preferences.getString('jwt_token');
    } catch (e) {
      Logger.error('Error retrieving token', e);
      return null;
    }
  }

  Future<void> savePairCode(String code) async {
    try {
      await _preferences.setString('pair_code', code);
    } catch (e) {
      Logger.error('Error saving pair code', e);
    }
  }

  String? getPairCode() {
    try {
      return _preferences.getString('pair_code');
    } catch (e) {
      Logger.error('Error retrieving pair code', e);
      return null;
    }
  }

  Future<void> saveUserData(dynamic userData) async {
    try {
      await _preferences.setString('user_data', jsonEncode(userData));
    } catch (e) {
      Logger.error('Error saving user data', e);
    }
  }

  dynamic getUserData() {
    try {
      final data = _preferences.getString('user_data');
      return data != null ? jsonDecode(data) : null;
    } catch (e) {
      Logger.error('Error retrieving user data', e);
      return null;
    }
  }

  Future<void> remove(String key) async {
    try {
      await _preferences.remove(key);
    } catch (e) {
      Logger.error('Error removing from storage', e);
    }
  }

  Future<void> clearAll() async {
    try {
      await _preferences.clear();
    } catch (e) {
      Logger.error('Error clearing storage', e);
    }
  }
}
