import 'dart:math';

import 'package:material_ui/material_ui.dart';

class ScaledViewport extends StatelessWidget {
  final Widget child;
  final double logicalWidth;
  final double logicalHeight;

  const ScaledViewport({
    super.key,
    required this.logicalWidth,
    required this.logicalHeight,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = min(
          constraints.maxWidth / logicalWidth,
          constraints.maxHeight / logicalHeight,
        );

        final width = constraints.maxWidth / scale;
        final height = constraints.maxHeight / scale;

        return ClipRect(
          child: OverflowBox(
            alignment: Alignment.topLeft,
            minWidth: width,
            maxWidth: width,
            minHeight: height,
            maxHeight: height,
            child: Transform.scale(
              scale: scale,
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: width,
                height: height,
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}