import 'dart:developer';

import 'package:bookia_store/core/local/shared_pref.dart';
import 'package:bookia_store/core/service/Apis/apis.dart';
import 'package:bookia_store/core/service/Apis/dio_provider.dart';
import 'package:bookia_store/feature/wishlist/data/model/wishlist_model/wishlist_model.dart';

class WithlistRepo {
  static Future<WishlistModel?> getWithList() async {
    try {
      var response = await DioProvider.get(
        endPoint: Apis.wishlist,
        header: {"Authorization": "Bearer ${SharedPref.getToken()}"},
      );
      if (response.statusCode == 200) {
        var data = WishlistModel.fromJson(response.data);
        List<int> ids =
            data.data?.data?.map((toElement) => toElement.id ?? 0).toList() ??
            [];
        SharedPref.setListTostring(ids);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<WishlistModel?> removeFromWithList(int productId) async {
    try {
      var response = await DioProvider.post(
        endPoint: Apis.remove,
        header: {"Authorization": "Bearer ${SharedPref.getToken()}"},
        data: {"product_id": productId},
      );
      if (response.statusCode == 200) {
        var data = WishlistModel.fromJson(response.data);
        List<int> ids =
            data.data?.data?.map((toElement) => toElement.id ?? 0).toList() ??
            [];
        SharedPref.setListTostring(ids);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<WishlistModel?> addToWithList(int productId) async {
    try {
      var response = await DioProvider.post(
        endPoint: Apis.addToWishlist,
        header: {"Authorization": "Bearer ${SharedPref.getToken()}"},
        data: {"product_id": productId},

        //  data: {"product_id": productId},
      );
      if (response.statusCode == 200) {
        var data = WishlistModel.fromJson(response.data);
        List<int> ids =
            data.data?.data?.map((toElement) => toElement.id ?? 0).toList() ??
            [];
        SharedPref.setListTostring(ids);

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
