import 'package:shared_preferences/shared_preferences.dart';

import '../models/user.dart';

class UserService {
  static const String _nameKey = 'user_name';
  static const String _imageKey = 'user_profile_image';

  // =====================================
  // SALVAR USUÁRIO
  // =====================================

  static Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      _nameKey,
      user.name,
    );

    if (user.profileImage != null) {
      await prefs.setString(
        _imageKey,
        user.profileImage!,
      );
    } else {
      await prefs.remove(_imageKey);
    }
  }

  // =====================================
  // BUSCAR USUÁRIO
  // =====================================

  static Future<User?> getUser() async {
    final prefs = await SharedPreferences.getInstance();

    final name = prefs.getString(_nameKey);
    final image = prefs.getString(_imageKey);

    if (name == null || name.isEmpty) {
      return null;
    }

    return User(
      name: name,
      profileImage: image,
    );
  }

  // =====================================
  // VERIFICAR SE EXISTE USUÁRIO
  // =====================================

  static Future<bool> isLoggedIn() async {
    final user = await getUser();

    return user != null;
  }

  // =====================================
  // ATUALIZAR NOME
  // =====================================

  static Future<void> updateName(
    String name,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      _nameKey,
      name,
    );
  }

  // =====================================
  // ATUALIZAR IMAGEM
  // =====================================

  static Future<void> updateProfileImage(
    String imagePath,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      _imageKey,
      imagePath,
    );
  }

  // =====================================
  // LOGOUT
  // =====================================

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_nameKey);
    await prefs.remove(_imageKey);
  }
}