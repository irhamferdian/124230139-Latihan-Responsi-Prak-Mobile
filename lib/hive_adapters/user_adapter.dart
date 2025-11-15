import 'package:hive/hive.dart';
import '../models/user_model.dart';

class UserAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 1; 

  @override
  UserModel read(BinaryReader reader) {
    final map = Map<dynamic, dynamic>.from(reader.readMap());
    return UserModel.fromMap(map);
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer.writeMap(obj.toMap());
  }
}
