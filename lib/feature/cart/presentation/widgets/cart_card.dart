import 'package:bookia_store/core/styles/colors.dart';
import 'package:bookia_store/core/styles/text_styles.dart';
import 'package:bookia_store/feature/cart/data/models/cart_model/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CartCard extends StatelessWidget {
  const CartCard({
    super.key,
    required this.cartItem,
    required this.onDelete,
    required this.onDecrement,
    required this.onIncrement,
  });

  final CartItem cartItem;
  final VoidCallback onDelete;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.darkColor),
      ),
      child: SizedBox(
        height: 130,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                cartItem.itemProductImage ?? '',
                width: 95,
                height: 130,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 95,
                  height: 130,
                  color: AppColors.borderColor,
                  child: const Icon(Icons.image_not_supported),
                ),
              ),
            ),
            const Gap(12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// Product Name + Delete
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          cartItem.itemProductName ?? '',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyles.body.copyWith(
                            color: AppColors.greyColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: onDelete,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        splashRadius: 20,
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),

                  Text(
                    "\$${cartItem.itemProductPriceAfterDiscount?.toStringAsFixed(2) ?? '0.00'}",
                    style: TextStyles.subtitle2,
                  ),

                  Row(
                    children: [
                      _ActionButton(icon: Icons.remove, onTap: onDecrement),

                      const SizedBox(width: 10),

                      SizedBox(
                        width: 30,
                        child: Text(
                          "${cartItem.itemQuantity ?? 0}",
                          textAlign: TextAlign.center,
                          style: TextStyles.body,
                        ),
                      ),

                      const SizedBox(width: 10),

                      _ActionButton(icon: Icons.add, onTap: onIncrement),

                      const Spacer(),

                      Flexible(
                        child: Text(
                          "\$${cartItem.itemTotal?.toStringAsFixed(2) ?? '0.00'}",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.end,
                          style: TextStyles.subtitle2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.borderColor,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 18),
        ),
      ),
    );
  }
}
