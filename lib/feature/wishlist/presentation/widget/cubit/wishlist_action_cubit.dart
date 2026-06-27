import 'package:bookia_store/core/local/shared_pref.dart';
import 'package:bookia_store/feature/wishlist/data/repo/withlist_repo.dart';
import 'package:bookia_store/feature/wishlist/presentation/widget/cubit/wishlist_action_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistActionCubit extends Cubit<WishlistActionState> {
  WishlistActionCubit() : super(InitialWishlistActionState());

  Future<void> addToWishList(int id) async {
    emit(LoadingWishlistActionState());
    var data = await WithlistRepo.addToWithList(id);
    if (data != null) {
      emit(SuccessWishlistActionState(data.message ?? " "));
    } else {
      emit(FailureWishlistActionState("Error While Removing"));
    }
  }

  Future<void> removeFromWishList(int id) async {
    emit(LoadingWishlistActionState());
    var data = await WithlistRepo.removeFromWithList(id);
    if (data != null) {
      emit(SuccessWishlistActionState(data.message ?? " "));
    } else {
      emit(FailureWishlistActionState("Error While Removing"));
    }
  }

  bool checkIdsOfWishlist(int id) {
    var wishListIds = SharedPref.getListToString();
    return wishListIds.contains(id);
  }
}
