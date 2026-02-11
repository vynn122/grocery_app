import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ProductShimmer extends StatelessWidget {
  final int itemCount;

  const ProductShimmer({this.itemCount = 6, super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double screenWidth = constraints.maxWidth;
        final crossAxisSpacing = 10.0;
        final padding = 10.0 * 2;
        final itemWidth = (screenWidth - padding - crossAxisSpacing) / 2;
        final itemHeight = itemWidth / 0.6;

        return GridView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: itemCount,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisSpacing: crossAxisSpacing,
            crossAxisSpacing: crossAxisSpacing,
            childAspectRatio: itemWidth / itemHeight,
          ),
          itemBuilder: (context, index) {
            return Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
