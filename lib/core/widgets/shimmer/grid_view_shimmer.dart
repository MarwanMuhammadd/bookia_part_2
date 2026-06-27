import 'package:bookia_store/core/widgets/shimmer/shimmer_book.dart';
import 'package:flutter/material.dart';

class GridViewShimmer extends StatelessWidget {
  const GridViewShimmer({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: 280,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
        ),

        itemCount: 6,
        itemBuilder: (context, index) => ShimmerBook(),
      ),
    );
  }
}
