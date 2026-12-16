import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/sizes.dart';

class CgridLayout extends StatelessWidget {
  const CgridLayout({
    super.key,
    required this.itemCount,
    this.mainAxisExtent = 185,
    required this.itemBuilder,
  });

  final int itemCount;
  final double? mainAxisExtent;
  final Widget? Function(BuildContext, int) itemBuilder;
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: itemCount,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: mainAxisExtent,
        mainAxisSpacing: Csizes.gridViewSpacing,
        crossAxisSpacing: Csizes.gridViewSpacing,
      ),
      itemBuilder: itemBuilder,
    );
  }
}