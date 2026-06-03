import 'package:flutter/material.dart';

class MapProvider extends ChangeNotifier {
  List<dynamic> _locations = [];

  List<dynamic> get locations => _locations;

  Future<void> fetchLocations() async {
    // TODO: Implement fetch locations logic
    notifyListeners();
  }

  Future<void> centerOnLocation(double latitude, double longitude) async {
    // TODO: Implement center on location logic
    notifyListeners();
  }
}
