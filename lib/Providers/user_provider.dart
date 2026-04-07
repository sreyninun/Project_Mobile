import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui; // ← បន្ថែម
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  String _username = 'Un Sreynin';
  String _email = 'unsreynin3@gmail.com';
  Uint8List? _profileImageBytes;

  String get username => _username;
  String get email => _email;
  Uint8List? get profileImageBytes => _profileImageBytes;
  bool get hasProfileImage => _profileImageBytes != null;

  Future<void> loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _username = prefs.getString('username') ?? 'Un Sreynin';
    _email = prefs.getString('email') ?? 'unsreynin3@gmail.com';

    final imageString = prefs.getString('profileImage');
    if (imageString != null && imageString.isNotEmpty) {
      try {
        _profileImageBytes = base64Decode(imageString);
      } catch (e) {
        _profileImageBytes = null;
      }
    }
    notifyListeners();
  }

  Future<void> updateProfile({
    required String username,
    required String email,
  }) async {
    _username = username;
    _email = email;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', username);
    await prefs.setString('email', email);
    notifyListeners();
  }

  Future<void> updateProfileImageBytes(Uint8List bytes) async {
    // ← Resize image ឲ្យតូច
    final resized = await _resizeImage(bytes);
    _profileImageBytes = resized;

    try {
      final prefs = await SharedPreferences.getInstance();
      final base64String = base64Encode(resized);
      if (base64String.length < 500) {
        await prefs.setString('profileImage', base64String);
      }
    } catch (e) {
      debugPrint('Error saving image: $e');
    }
    notifyListeners();
  }

  // ← Resize image 300x300
  Future<Uint8List> _resizeImage(Uint8List bytes) async {
    final codec = await instantiateImageCodec(
      bytes,
      targetWidth: 200,
      targetHeight: 200,
    );
    final frame = await codec.getNextFrame();
    final image = frame.image;
    final byteData = await image.toByteData(format: ImageByteFormat.png);
    return byteData!.buffer.asUint8List();
  }

  Future<void> removeProfileImage() async {
    _profileImageBytes = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('profileImage');
    notifyListeners();
  }

  ImageProvider? getImageProvider() {
    if (_profileImageBytes != null) {
      return MemoryImage(_profileImageBytes!);
    }
    return null;
  }
}
