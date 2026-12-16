
import 'package:flutter/material.dart';
import 'package:quizz_app/common/widgets/curvewidgets/curve_widgets.dart';

class CcurveEdgeWidget extends StatelessWidget {
  const CcurveEdgeWidget({
    super.key, this.child,
  });

  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: CcustomCurveEdges(),
      child: child,
    );
  }
}