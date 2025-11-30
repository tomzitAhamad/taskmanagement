import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:task_management_prac/data/model/user_model.dart';

class Authcontroller {
  static String tokenKey = 'token';
  static String userKey = 'user';
  static String? accessToken;
  static UserModel? user;
  static Future<void> saveUserData(String token, UserModel usermodel) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString(tokenKey, token);
    sharedPreferences.setString(userKey, jsonEncode(usermodel.toJson()));
    accessToken = token;
    user = usermodel;
  }

  static Future<void> getUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token = sharedPreferences.getString('token');
    if (token != null) {
      accessToken = token;
      UserModel usermodel = UserModel.fromJson(
        jsonDecode(sharedPreferences.getString(userKey)!),
      );
    }
  }

  static Future<bool> isAlreadyLoggedIn() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token = sharedPreferences.getString(tokenKey);
    if (token != null) {
      return true;
    } else {
      return false;
    }
  }

  static Future<void> clearData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.clear();
  }
}
