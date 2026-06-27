import 'package:bookia_store/core/constant/app_images.dart';
import 'package:bookia_store/core/routes/navigations.dart';
import 'package:bookia_store/core/styles/colors.dart';
import 'package:bookia_store/core/widgets/custom_svg_picture.dart';
import 'package:bookia_store/core/widgets/dialogs.dart';
import 'package:bookia_store/feature/wishlist/presentation/widget/cubit/wishlist_action_cubit.dart';
import 'package:bookia_store/feature/wishlist/presentation/widget/cubit/wishlist_action_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistAction extends StatelessWidget {
  const WishlistAction({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WishlistActionCubit(),
      child: BlocConsumer<WishlistActionCubit, WishlistActionState>(
        listener: (context, state) {
          if (state is LoadingWishlistActionState) {
            showLoadingDialog(context);
          } else if (state is SuccessWishlistActionState) {
            pop(context);
            showToast(context, state.message, TypeDialog.success);
          } else {
            pop(context);
            showToast(context, "error happend");
          }
        },
        builder: (context, state) {
          var cubit = context.read<WishlistActionCubit>();
          bool changed = cubit.checkIdsOfWishlist(id);
          return InkWell(
            onTap: () {
              changed ? cubit.removeFromWishList(id) : cubit.addToWishList(id);
            },
            child: CustomSvgPicture(
              path: AppImages.bookmarkSvg,
              color: changed ? AppColors.primaryColor : null,
            ),
          );
        },
      ),
    );
  }
}
