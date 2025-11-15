class UserModel {
  final String username;
  final String password; 

  UserModel({required this.username, required this.password});

  Map<String, dynamic> toMap() => {
        'username': username,
        'password': password,
      };

  factory UserModel.fromMap(Map<dynamic, dynamic> map) {
    return UserModel(
      username: map['username'] as String,
      password: map['password'] as String,
    );
  }
}
