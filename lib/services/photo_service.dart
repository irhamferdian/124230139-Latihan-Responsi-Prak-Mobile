import 'dart:convert';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PhotoService {
  static const String keyProfilePhoto = "profile_photo";

  
  static Future<String?> pickFromCamera() async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.camera);

    if (file == null) return null;

    final bytes = await File(file.path).readAsBytes();
    final base64Image = base64Encode(bytes);

    await saveProfilePhoto(base64Image);
    return base64Image;
  }

  
  static Future<void> saveProfilePhoto(String base64) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyProfilePhoto, base64);
  }

  
  static Future<String?> loadProfilePhoto() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyProfilePhoto);
  }
}
