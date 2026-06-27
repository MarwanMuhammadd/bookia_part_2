import 'package:bookia_store/core/routes/navigations.dart';
import 'package:bookia_store/core/routes/routes.dart';
import 'package:bookia_store/core/styles/colors.dart';
import 'package:bookia_store/core/styles/text_styles.dart';
import 'package:bookia_store/feature/home/data/model/best_seller_model/product.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.book, required this.widget});

  final Product book;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        pushTo(context, Routes.details, extra: book);
      },
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.secondaryColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Expanded(
              child: Hero(
                tag: book.id ?? "",
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: () {
                    final imageUrl = book.image;
                    return (imageUrl != null && imageUrl.isNotEmpty)
                        ? Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          )
                        : Container(
                            width: double.infinity,
                            color: Colors.grey[300],
                          );
                  }(),
                ),
              ),
            ),
            Gap(12),
            Column(
              children: [
                SizedBox(
                  height: 50,
                  child: Text(
                    book.name ?? '',
                    maxLines: 2,
                    style: TextStyles.caption1,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("\$ ${book.price}", style: TextStyles.caption1),
                widget,
              ],
            ),
          ],
        ),
      ),
    );
  }
}
