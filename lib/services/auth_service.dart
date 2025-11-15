import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import 'hive_service.dart';

class AuthService {
  final HiveService _hiveService = HiveService();
  final SharedPreferences prefs;

  AuthService({required this.prefs});

  Future<bool> register(String username, String password) async {
    if (_hiveService.userExists(username)) return false;
    final user = UserModel(username: username, password: password);
    await _hiveService.addUser(user);
    return true;
  }

  bool login(String username, String password) {
    final user = _hiveService.getUser(username);
    if (user == null) return false;
    final ok = user.password == password;
    if (ok) {
      prefs.setString('session_username', username);
    }
    return ok;
  }

  void logout() {
    prefs.remove('session_username');
  }

  String? getCurrentUsername() {
    return prefs.getString('session_username');
  }
}
