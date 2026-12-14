import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  String? _userName;
  String? _userEmail;

  // Mock "baza" registrovanih korisnika dok ne povežemo pravi backend (KT3)
  final Map<String, Map<String, String>> _registeredUsers = {
    "tara@gmail.com": {"password": "123456", "name": "Tara"},
    "nina@gmail.com": {"password": "123456", "name": "Nina"},
  };

  bool get isLoggedIn => _isLoggedIn;
  String? get userName => _userName;
  String? get userEmail => _userEmail;

  bool isEmailRegistered(String email) {
    return _registeredUsers.containsKey(email.toLowerCase());
  }

  /// Vraća true ako je registracija uspela, false ako nalog sa tim mejlom već postoji
  bool register({required String name, required String email, required String password}) {
    final key = email.toLowerCase();
    if (_registeredUsers.containsKey(key)) {
      return false;
    }
    _registeredUsers[key] = {"password": password, "name": name};
    _isLoggedIn = true;
    _userEmail = key;
    _userName = name;
    notifyListeners();
    return true;
  }

  /// Vraća true ako su mejl i lozinka tačni, false ako nalog ne postoji ili je lozinka pogrešna
  bool login({required String email, required String password}) {
    final key = email.toLowerCase();
    final user = _registeredUsers[key];
    if (user == null || user["password"] != password) {
      return false;
    }
    _isLoggedIn = true;
    _userEmail = key;
    _userName = user["name"];
    notifyListeners();
    return true;
  }

  void logout() {
    _isLoggedIn = false;
    _userName = null;
    _userEmail = null;
    notifyListeners();
  }
}