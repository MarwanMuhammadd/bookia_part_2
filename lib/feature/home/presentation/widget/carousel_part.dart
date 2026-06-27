import 'package:bookia_store/feature/home/presentation/cubit/home_cubit.dart';
import 'package:bookia_store/feature/home/presentation/cubit/home_state.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CarouselPart extends StatefulWidget {
  const CarouselPart({super.key});

  @override
  State<CarouselPart> createState() => _CarouselPartState();
}

class _CarouselPartState extends State<CarouselPart> {
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        var cubit = context.read<HomeCubit>();

        return Column(
          children: [
            Skeletonizer(
              enabled: state is! HomeStateSuccess,
              child: CarouselSlider.builder(
                options: CarouselOptions(
                  height: 150, // length of widget
                  aspectRatio: 16 / 9,
                  viewportFraction: 0.8, // control in fraction selected item
                  initialPage: 0,
                  enableInfiniteScroll: true,
                  reverse: false,
                  autoPlay: false,

                  enlargeCenterPage: true,
                  enlargeFactor: 0.3,
                  onPageChanged: (index, reason) {
                    setState(() {
                      activeIndex = index;
                    });
                  },
                  scrollDirection: Axis.horizontal,
                ),
                itemCount: cubit.sliders.length,
                itemBuilder:
                    (BuildContext context, int itemIndex, int pageViewIndex) {
                      final imageUrl = cubit.sliders[itemIndex].image;
                      return ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(20),
                        child: (imageUrl != null && imageUrl.isNotEmpty)
                            ? Image.network(
                                imageUrl,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              )
                            : Container(
                                width: double.infinity,
                                color: Colors.grey[300],
                              ),
                      );
                    },
              ),
            ),
            if (cubit.sliders.isNotEmpty) ...[
              Gap(12),
              AnimatedSmoothIndicator(
                activeIndex: activeIndex,
                count: cubit.sliders.length,
                effect: ExpandingDotsEffect(dotHeight: 10, dotWidth: 10),
              ),
            ],
          ],
        );
      },
    );
  }
}
