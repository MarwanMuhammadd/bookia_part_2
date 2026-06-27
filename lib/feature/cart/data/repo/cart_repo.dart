import 'dart:developer';

import 'package:bookia_store/core/local/shared_pref.dart';
import 'package:bookia_store/core/service/Apis/apis.dart';
import 'package:bookia_store/core/service/Apis/dio_provider.dart';
import 'package:bookia_store/feature/cart/data/models/cart_model/cart_model.dart';

class CartRepo {
  static Future<CartModel?> getCart() async {
    try {
      var response = await DioProvider.get(
        endPoint: Apis.cart,
        header: {"Authorization": "Bearer ${SharedPref.getToken()}"},
      );
      if (response.statusCode == 200) {
        var data = CartModel.fromJson(response.data);
        // List<int> ids =
        //     data.data?.data?.map((toElement) => toElement.id ?? 0).toList() ??
        //     [];
        // SharedPref.setListTostring(ids);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<CartModel?> removeCart(int cartItemId) async {
    try {
      var response = await DioProvider.post(
        endPoint: Apis.removeFromCart,
        header: {"Authorization": "Bearer ${SharedPref.getToken()}"},
        data: {"cart_item_id": cartItemId},
      );
      if (response.statusCode == 200) {
        var data = CartModel.fromJson(response.data);
        List<int> ids =
            data.data?.cartItems?.map((toElement) => toElement.itemProductId ?? 0).toList() ??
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

  static Future<CartModel?> addToCart(int productId) async {
    try {
      var response = await DioProvider.post(
        endPoint: Apis.addToCart,
        header: {"Authorization": "Bearer ${SharedPref.getToken()}"},
        data: {"product_id": productId},

        //  data: {"product_id": productId},
      );
      if (response.statusCode == 201) {
        var data = CartModel.fromJson(response.data);
        List<int> ids =
            data.data?.cartItems?.map((toElement) => toElement.itemProductId ?? 0).toList() ??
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

  static Future<CartModel?> updateCart(int cartItemId, int quantity) async {
    try {
      var response = await DioProvider.post(
        endPoint: Apis.updateFromCart,
        header: {"Authorization": "Bearer ${SharedPref.getToken()}"},
        data: {"cart_item_id": cartItemId, "quantity": quantity},

        //  data: {"product_id": productId},
      );
      if (response.statusCode == 201) {
        var data = CartModel.fromJson(response.data);
        List<int> ids =
            data.data?.cartItems?.map((toElement) => toElement.itemProductId ?? 0).toList() ??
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
