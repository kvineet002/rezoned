import 'package:flutter/material.dart';

class TimelineProvider extends ChangeNotifier {
  List<dynamic> _events = [];

  List<dynamic> get events => _events;

  Future<void> fetchEvents() async {
    // TODO: Implement fetch events logic
    notifyListeners();
  }

  Future<void> addEvent(dynamic event) async {
    // TODO: Implement add event logic
    notifyListeners();
  }

  Future<void> deleteEvent(String eventId) async {
    // TODO: Implement delete event logic
    notifyListeners();
  }
}
