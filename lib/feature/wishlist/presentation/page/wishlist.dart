

import 'dart:developer';

import 'package:bookia_store/core/local/shared_pref.dart';
import 'package:bookia_store/core/styles/colors.dart';
import 'package:bookia_store/core/styles/text_styles.dart';
import 'package:bookia_store/core/widgets/dialogs.dart';
import 'package:bookia_store/core/widgets/main_utton.dart';
import 'package:bookia_store/core/widgets/product_card.dart';
import 'package:bookia_store/feature/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:bookia_store/feature/wishlist/presentation/cubit/wishlist_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class WishListScreen extends StatelessWidget {
  const WishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    log(SharedPref.getToken());
    return Scaffold(
      appBar: AppBar(title: Text("WishList", style: TextStyles.body)),
      body: BlocConsumer<WishlistCubit, WishlistState>(
        listener: (context, state) {
          if (state is WishlistRemovedState) {
            showToast(context, "Removed from WhishList", TypeDialog.success);
          } else if (state is WishListFailureState) {
            showToast(context, "Error Here", TypeDialog.success);
          }
        },
        builder: (context, state) {
          var cubit = context.read<WishlistCubit>();
          if (cubit.product.isEmpty) {
            return Center(child: Text("WishList is empty"));
          }
          return Skeletonizer(
            enabled:
                state is! WishlistGetState && state is! WishlistRemovedState,
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cubit.product.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 280,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
              ),
              itemBuilder: (context, index) {
                final book = cubit.product[index];
                return ProductCard(
                  book: book,
                  widget: SizedBox(
                    width: 72,
                    height: 27,
                    child: MainButton(
                      text: "Delete",
                      onPressed: () {
                        cubit.removedFromWishlist(book.id!);
                      },
                      bgColor: AppColors.errorColor,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
