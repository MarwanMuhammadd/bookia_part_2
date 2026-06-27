import 'package:bookia_store/feature/home/data/model/best_seller_model/product.dart';
import 'package:bookia_store/feature/wishlist/data/repo/withlist_repo.dart';
import 'package:bookia_store/feature/wishlist/presentation/cubit/wishlist_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit() : super(WishlistInitialState());
  List<Product> product = [Product(), Product(), Product(), Product()];
  Future<void> getWishList() async {
    emit(WishlistLoadingState());
    var response = await WithlistRepo.getWithList();
    if (response != null) {
      product = response.data?.data ?? [];
      emit(WishlistGetState());
    } else {
      emit(WishListFailureState());
    }
  }

  Future<void> removedFromWishlist(int productId) async {
    Product productedSelected = product.firstWhere(
      (product) => product.id == productId,
    );
    var response = await WithlistRepo.removeFromWithList(
      productedSelected.id ?? 0,
    );
    if (response != null) {
      product = response.data?.data ?? [];
      emit(WishlistRemovedState());
    } else {
      emit(WishListFailureState());
    }
  }
}
