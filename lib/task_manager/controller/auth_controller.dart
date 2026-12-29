import 'dart:convert';

import 'package:task_manager_app_with_api/task_manager/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController {
  static String ? token;
  static UserModel ? userData;

  static Future<void> saveUserData(UserModel model, String token) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    await sharedPreferences.setString('token', token);
    await sharedPreferences.setString('user-data', jsonEncode(model.toJson()));

    AuthController.token = token;
    userData = model;
  }

  static Future<void> getUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    String? tkn = sharedPreferences.getString('token');
    if (tkn != null) {
      token = tkn;
    }

    String? uData = sharedPreferences.getString('user-data');
    if (uData != null) {
      try {
        final decoded = jsonDecode(uData);
        if (decoded is Map<String, dynamic>) {
          userData = UserModel.fromJson(decoded);
        }
      } catch (_) {
        await sharedPreferences.remove('user-data');
      }
    }
  }

  static Future<void> clearUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.clear();
    token = null;
    userData = null;
  }

  static Future<bool> isUserLogin() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    String? tkn = sharedPreferences.getString('token');

    return tkn != null;
  }
}