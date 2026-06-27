import 'package:bookia_store/core/constant/app_images.dart';
import 'package:bookia_store/core/widgets/custom_svg_picture.dart';
import 'package:bookia_store/core/widgets/my_body_view.dart';
import 'package:bookia_store/feature/home/presentation/cubit/home_cubit.dart';
import 'package:bookia_store/feature/home/presentation/widget/best_seller.dart';
import 'package:bookia_store/feature/home/presentation/widget/carousel_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MyBodyView(
      child: Scaffold(
        appBar: AppBar(
          leading: Row(
            children: [CustomSvgPicture(path: AppImages.logoSvg, height: 30)],
          ),
          leadingWidth: 120,
          actions: [
            IconButton(
              icon: CustomSvgPicture(path: AppImages.searchSvg),
              onPressed: () {},
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            await context.read<HomeCubit>().getHomeData();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(children: [CarouselPart(), BestSeller()]),
          ),
        ),
      ),
    );
  }
}
