import 'package:bookia_store/core/local/shared_pref.dart';
import 'package:bookia_store/feature/profile/data/repo/profile_repo.dart';
import 'package:bookia_store/feature/splash/cubit/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitialState());

  Future<void> getInitUser() async {
    if (SharedPref.getToken().isEmpty) {
      emit(SplashFailureState());
      return;
    }
    var data = await ProfileRepo.getProfile();
    if (data != null) {
      emit(SplashSuccessState());
    } else {
      emit(SplashFailureState());
    }
  }
}
