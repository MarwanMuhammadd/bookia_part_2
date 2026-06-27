import 'dart:developer';

import 'package:bookia_store/core/local/shared_pref.dart';
import 'package:bookia_store/core/service/Apis/apis.dart';
import 'package:bookia_store/core/service/Apis/dio_provider.dart';
import 'package:bookia_store/feature/auth/data/models/auth_model/auth_model.dart';
import 'package:bookia_store/feature/auth/data/models/auth_params.dart';

class AuthRepo {
  static Future<AuthModel?> register(AuthParams params) async {
    try {
      var response = await DioProvider.post(
        endPoint: Apis.register,
        data: params.toJson(),
      );
      if (response.statusCode == 201) {
        var data = AuthModel.fromMap(response.data);
        SharedPref.setToken(data.data?.token);
        SharedPref.setUserInfo(data.data?.user);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<AuthModel?> login(AuthParams params) async {
    try {
      var response = await DioProvider.post(
        endPoint: Apis.login,
        data: params.toJson(),
      );
      if (response.statusCode == 200) {
        var data = AuthModel.fromMap(response.data);
        SharedPref.setToken(data.data?.token);
        SharedPref.setUserInfo(data.data?.user);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }
}
