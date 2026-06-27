import 'dart:developer';

import 'package:bookia_store/core/local/shared_pref.dart';
import 'package:bookia_store/core/styles/text_styles.dart';
import 'package:bookia_store/core/widgets/dialogs.dart';
import 'package:bookia_store/core/widgets/my_body_view.dart';
import 'package:bookia_store/feature/cart/presentation/cubit/cart_cubit.dart';
import 'package:bookia_store/feature/cart/presentation/cubit/cart_state.dart';
import 'package:bookia_store/feature/cart/presentation/widgets/cart_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    log(SharedPref.getToken());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("My Cart", style: TextStyles.body),
      ),
      body: BlocConsumer<CartCubit, CartState>(
        listener: (context, state) {
          if (state is GetCartLoaded && state.message != null) {
            showToast(context, state.message!, TypeDialog.success);
          } else if (state is GetCartError) {
            showToast(context, "Something went wrong", TypeDialog.error);
          }
        },
        builder: (context, state) {
          var cubit = context.read<CartCubit>();
          if (cubit.cartItems.isEmpty ) {
            return Center(child: Text("Cart is empty"));
          }
          return Skeletonizer(
            enabled: state is GetCartLoading,
            child: MyBodyView(
              child: ListView.separated(
                itemCount: cubit.cartItems.length,
                separatorBuilder: (context, index) => Gap(10),
                itemBuilder: (BuildContext context, int index) {
                  final item = cubit.cartItems[index];
                  return CartCard(
                    cartItem: item,
                    onDelete: () {
                      cubit.removeFromCart(item.itemId!);
                    },
                    onDecrement: () {
                      if ((item.itemQuantity ?? 1) <= 1) {
                        cubit.removeFromCart(item.itemId!);
                      } else {
                        cubit.updateCart(
                            item.itemId!, (item.itemQuantity ?? 1) - 1);
                      }
                    },
                    onIncrement: () {
                      final currentQty = item.itemQuantity ?? 1;
                      final stock = item.itemProductStock ?? 0;
                      if (currentQty < stock) {
                        cubit.updateCart(item.itemId!, currentQty + 1);
                      } else {
                        showToast(context, "Cannot exceed available stock",
                            TypeDialog.error);
                      }
                    },
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
