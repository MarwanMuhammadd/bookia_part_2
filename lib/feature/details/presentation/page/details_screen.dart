import 'package:bookia_store/core/constant/app_images.dart';
import 'package:bookia_store/core/routes/navigations.dart';
import 'package:bookia_store/core/styles/colors.dart';
import 'package:bookia_store/core/styles/text_styles.dart';
import 'package:bookia_store/core/widgets/custom_svg_picture.dart';
import 'package:bookia_store/core/widgets/main_utton.dart';
import 'package:bookia_store/core/widgets/my_body_view.dart';
import 'package:bookia_store/feature/home/data/model/best_seller_model/product.dart';
import 'package:bookia_store/feature/wishlist/presentation/widget/wishlist_action.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                pop(context);
              },
              child: CustomSvgPicture(path: AppImages.backSvg),
            ),
            WishlistAction(id: product.id ?? 0),
          ],
        ),
      ),
      body: MyBodyView(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Hero(
                tag: product.id ?? "",
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(10),
                  child: Image.network(
                    product.image ?? " ",
                    width: 180,
                    height: 270,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Gap(10),
              Text(
                product.name ?? "",
                style: TextStyles.headline,
                textAlign: TextAlign.center,
              ),
              Gap(10),
              Text(
                product.category ?? "",
                style: TextStyles.caption1.copyWith(
                  color: AppColors.primaryColor,
                ),
              ),
              Gap(20),
              Text(
                product.description ?? "",
                textAlign: TextAlign.justify,
                style: TextStyles.caption2.copyWith(color: AppColors.darkColor),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(22, 5, 22, 22),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("\$ ${product.price}", style: TextStyles.title),
            MainButton(
              minWidth: 200,
              text: "Add to card",
              onPressed: () {},
              bgColor: AppColors.darkColor,
            ),
          ],
        ),
      ),
    );
  }
}
