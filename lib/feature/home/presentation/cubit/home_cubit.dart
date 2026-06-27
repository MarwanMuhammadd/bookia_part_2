import 'package:bookia_store/feature/home/data/home_repo/home_repo.dart';
import 'package:bookia_store/feature/home/data/model/best_seller_model/best_seller_model.dart';
import 'package:bookia_store/feature/home/data/model/best_seller_model/product.dart';
import 'package:bookia_store/feature/home/data/model/slider_model/slider.dart';
import 'package:bookia_store/feature/home/data/model/slider_model/slider_model.dart';
import 'package:bookia_store/feature/home/presentation/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitailState());
  List<Slider> sliders = [Slider(), Slider(), Slider()];
  List<Product> products = [
    Product(),
    Product(),
    Product(),
    Product(),
    Product(),
  ];

  Future<void> getHomeData() async {
    emit(HomeStateLoading());
    var results = await Future.wait([
      HomeRepo.getSlider(),
      HomeRepo.getBestSeller(),
    ]);
    var getSliderResponse = results[0] as SliderModel?;
    var getBestSellerResponse = results[1] as BestSellerModel?;

    if (getSliderResponse != null || getBestSellerResponse != null) {
      sliders = getSliderResponse?.data?.sliders ?? [];
      products = getBestSellerResponse?.data?.products ?? [];
      emit(HomeStateSuccess());
    } else {
      emit(HomeStateFailure());
    }
  }
}
