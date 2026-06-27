import 'dart:convert';

import 'package:bookia_store/feature/auth/data/models/auth_model/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class SharedPref {
  static late SharedPreferences sharedPreferences;
  static const String kToken = "token";
  static const String kUser = "user";
  static const String kWishList = "wishList";

  static Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static void setListTostring(List<int> productId) {
    //convert [1,2,3] to ["1" , "2", "3"]
    var prosuctIdString = productId.map((e) => e.toString()).toList();
    setStringList(kWishList, prosuctIdString);
  }

  static List<int> getListToString() {
    //convert ["1" , "2", "3"] to  [1,2,3]
    var prosuctIdInt = getStringList(kWishList);
    return prosuctIdInt.map((e) => int.tryParse(e) ?? 0).toList();
  }

  static void setToken(String? token) {
    if (token == null) return;
    setString(kToken, token);
  }

  static String getToken() {
    return getString(kToken);
  }

  static void setUserInfo(User? user) {
    if (user == null) return;
    //object => json => String
    var userJson = user.toJson();
    var userString = jsonEncode(userJson);
    setString(kUser, userString);
  }

  static User? getUserInfo() {
    //String => json => object
    var userString = getString(kUser);
    if (userString.isEmpty) return null;
    var json = jsonDecode(userString);
    return User.fromJson(json);
  }

  static Future<void> setString(String key, String value) async {
    await sharedPreferences.setString(key, value);
  }

  static String getString(String key) {
    return sharedPreferences.getString(key) ?? '';
  }

  static void setStringList(String key, List<String> items) {
    sharedPreferences.setStringList(key, items);
  }

  static List<String> getStringList(String key) {
    return sharedPreferences.getStringList(key) ?? [];
  }

  Future<void> setBool(String key, bool value) async {
    await sharedPreferences.setBool(key, value);
  }

  bool getBool(String key) {
    return sharedPreferences.getBool(key) ?? false;
  }
}
