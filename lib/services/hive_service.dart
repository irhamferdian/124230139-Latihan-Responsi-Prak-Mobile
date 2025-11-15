import 'package:hive/hive.dart';
import '../models/user_model.dart';

class HiveService {
  final Box _usersBox = Hive.box('users');

  
  Future<void> addUser(UserModel user) async {
    
    await _usersBox.put(user.username, user.toMap());
  }

  
  UserModel? getUser(String username) {
    final map = _usersBox.get(username);
    if (map == null) return null;
    return UserModel.fromMap(Map<dynamic, dynamic>.from(map));
  }

  
  bool userExists(String username) {
    return _usersBox.containsKey(username);
  }
}
