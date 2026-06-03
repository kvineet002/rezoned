import 'package:flutter/material.dart';

class LocationProvider extends ChangeNotifier {
  List<dynamic> _locations = [];
  bool _isTracking = false;

  List<dynamic> get locations => _locations;
  bool get isTracking => _isTracking;

  Future<void> startTracking() async {
    try {
      // TODO: Implement start tracking logic
      _isTracking = true;
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> stopTracking() async {
    try {
      // TODO: Implement stop tracking logic
      _isTracking = false;
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> fetchLocations() async {
    try {
      // TODO: Implement fetch locations logic
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }
}
