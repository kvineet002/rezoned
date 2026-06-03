import 'package:flutter/material.dart';

class OnboardingProvider extends ChangeNotifier {
  int _currentStep = 0;
  String? _pairCode;
  String? _email;
  String? _name;
  String? _photoUrl;

  int get currentStep => _currentStep;
  String? get pairCode => _pairCode;
  String? get email => _email;
  String? get name => _name;
  String? get photoUrl => _photoUrl;

  void setPairCode(String code) {
    _pairCode = code;
    notifyListeners();
  }

  void setEmail(String email) {
    _email = email;
    notifyListeners();
  }

  void setName(String name) {
    _name = name;
    notifyListeners();
  }

  void setPhotoUrl(String url) {
    _photoUrl = url;
    notifyListeners();
  }

  void nextStep() {
    _currentStep++;
    notifyListeners();
  }

  void previousStep() {
    if (_currentStep > 0) {
      _currentStep--;
      notifyListeners();
    }
  }

  void reset() {
    _currentStep = 0;
    _pairCode = null;
    _email = null;
    _name = null;
    _photoUrl = null;
    notifyListeners();
  }
}
