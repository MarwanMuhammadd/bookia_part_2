import 'dart:developer';

import 'package:bookia_store/core/service/Apis/apis.dart';
import 'package:bookia_store/core/service/Apis/dio_provider.dart';
import 'package:bookia_store/feature/home/data/model/best_seller_model/best_seller_model.dart';
import 'package:bookia_store/feature/home/data/model/slider_model/slider_model.dart';

class HomeRepo {
  static Future<SliderModel?> getSlider() async {
    try {
      var response = await DioProvider.get(endPoint: Apis.slider);
      if (response.statusCode == 200) {
        return SliderModel.fromJson(response.data);
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<BestSellerModel?> getBestSeller() async {
    try {
      var response = await DioProvider.get(endPoint: Apis.bestseller);
      if (response.statusCode == 200) {
        return BestSellerModel.fromJson(response.data);
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }
}
