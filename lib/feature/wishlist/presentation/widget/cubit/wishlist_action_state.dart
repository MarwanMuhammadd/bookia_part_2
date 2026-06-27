class WishlistActionState {}

class InitialWishlistActionState extends WishlistActionState {}

class LoadingWishlistActionState extends WishlistActionState {}

class SuccessWishlistActionState extends WishlistActionState {
  final String message;
  SuccessWishlistActionState(this.message);
}

class FailureWishlistActionState extends WishlistActionState {
  final String message;
  FailureWishlistActionState(this.message);
}
