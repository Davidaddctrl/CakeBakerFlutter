import 'dart:math';

import 'package:material_ui/material_ui.dart';

class FlexWrap extends StatelessWidget {
  final List<Widget> children;
  final double minWidth;
  final double spacing;

  const FlexWrap({
    super.key,
    required this.minWidth,
    required this.spacing,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final fit = ((constraints.maxWidth + spacing) / (minWidth + spacing))
            .floor();
        final perRow = fit.clamp(1, max(1, children.length)).toInt();

        return Column(
          mainAxisSize: MainAxisSize.min,
          spacing: spacing,
          children: [
            for (var i = 0; i < children.length; i += perRow)
              Row(
                spacing: spacing,
                children: [
                  for (final child in children.skip(i).take(perRow))
                    Expanded(child: child),
                ],
              ),
          ],
        );
      },
    );
  }
}
