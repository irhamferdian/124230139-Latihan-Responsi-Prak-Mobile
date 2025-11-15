import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService;
  bool _isLoggedIn = false;
  String? _username;

  AuthProvider({required SharedPreferences prefs})
      : _authService = AuthService(prefs: prefs) {
    final u = _authService.getCurrentUsername();
    if (u != null) {
      _isLoggedIn = true;
      _username = u;
    }
  }

  bool get isLoggedIn => _isLoggedIn;
  String? get username => _username;

  Future<bool> register(String username, String password) async {
    final ok = await _authService.register(username, password);
    return ok;
  }

  bool login(String username, String password) {
    final ok = _authService.login(username, password);
    if (ok) {
      _isLoggedIn = true;
      _username = username;
      notifyListeners();
    }
    return ok;
  }

  void logout() {
    _authService.logout();
    _isLoggedIn = false;
    _username = null;
    notifyListeners();
  }
}
