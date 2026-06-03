import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'dart:developer' as developer;
import '../core/services/storage_service.dart';

class AuthProvider extends ChangeNotifier {
  bool _isAuthenticated = false;
  dynamic _user;
  String? _token;
  String? _error;
  bool _isLoading = false;

  // Getters
  bool get isAuthenticated => _isAuthenticated;
  dynamic get user => _user;
  String? get token => _token;
  String? get error => _error;
  bool get isLoading => _isLoading;

  final Dio _dio = Dio();
  final StorageService _storage = StorageService();
  final String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'http://192.168.137.1:3000',
  );

  AuthProvider() {
    // Configure Dio for development
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);
    _dio.options.validateStatus = (status) => status != null && status < 500;

    _checkAuthStatus();
  }

  // Check if user is already authenticated
  Future<void> _checkAuthStatus() async {
    _token = await _storage.getToken();
    if (_token != null) {
      _isAuthenticated = true;
      notifyListeners();
    }
  }

  // Create pair (User A flow)
  Future<String?> createPair(String email) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      developer.log('Creating pair with email: $email', name: 'AuthProvider');
      developer.log('API URL: $baseUrl/auth/create-pair', name: 'AuthProvider');

      final response = await _dio.post(
        '$baseUrl/auth/create-pair',
        data: {'email': email},
      );

      developer.log(
        'Response status: ${response.statusCode}',
        name: 'AuthProvider',
      );
      developer.log('Response data: ${response.data}', name: 'AuthProvider');

      final pairCode = response.data['pairCode'];
      developer.log('Pair code extracted: $pairCode', name: 'AuthProvider');

      await _storage.savePairCode(pairCode);

      _isLoading = false;
      notifyListeners();
      return pairCode;
    } catch (e) {
      developer.log('Error creating pair: $e', name: 'AuthProvider', error: e);
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // Join pair (User B flow)
  Future<void> joinPair({
    required String pairCode,
    required String email,
    required String name,
    String? photoUrl,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final response = await _dio.post(
        '$baseUrl/auth/join-pair',
        data: {
          'pairCode': pairCode,
          'email': email,
          'name': name,
          'photoUrl': photoUrl,
        },
      );

      _token = response.data['token'];
      _user = response.data['user'];

      await _storage.saveToken(_token!);
      await _storage.saveUserData(_user);

      _isAuthenticated = true;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // Login (email-only for MVP)
  Future<void> login(String email) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final response = await _dio.post(
        '$baseUrl/auth/login',
        data: {'email': email},
      );

      _token = response.data['token'];
      _user = response.data['user'];

      await _storage.saveToken(_token!);
      await _storage.saveUserData(_user);

      _isAuthenticated = true;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      _isLoading = true;
      notifyListeners();

      await _storage.clearAll();

      _isAuthenticated = false;
      _user = null;
      _token = null;
      _error = null;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
