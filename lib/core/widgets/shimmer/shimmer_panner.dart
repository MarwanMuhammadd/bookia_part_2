import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerPanner extends StatelessWidget {
  const ShimmerPanner({
    super.key,
    required this.width,
    required this.height,
    required this.borderRadius,
  });
  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          color: Colors.white,
        ),
      ),
    );
  }
}
