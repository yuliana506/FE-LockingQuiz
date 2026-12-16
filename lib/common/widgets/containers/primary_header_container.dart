import 'package:flutter/material.dart';
import 'package:quizz_app/common/widgets/containers/containers.dart';
import 'package:quizz_app/common/widgets/curvewidgets/curve_edge_widget.dart';
import 'package:quizz_app/util/constans/colors.dart';

class CprimaryHeaderContainer extends StatelessWidget {
  const CprimaryHeaderContainer({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CcurveEdgeWidget(
      child: Container(
        color: Ccolors.primary,
        child: Stack(
          children: [
            Positioned(
              top: -150,
              right: -250,
              child: CcircularContainer(
                backgroundColor: Ccolors.secondary.withOpacity(0.5),
              ),
            ),
            Positioned(
              top: 100,
              right: -300,
              child: CcircularContainer(
                backgroundColor: Ccolors.secondary.withOpacity(0.5),
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}