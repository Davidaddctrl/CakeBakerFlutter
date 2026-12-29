import 'package:cake_baker/ui/theme/app_container_theme.dart';
import 'package:cake_baker/utils/cutout_rectangle_border.dart';
import 'package:material_ui/material_ui.dart';

class ThemableContainer extends StatelessWidget {
  final AppContainerTheme containerTheme;
  final Widget child;
  final Size? cutOutSize;

  const ThemableContainer({
    super.key,
    required this.containerTheme,
    required this.child,
    this.cutOutSize
  });

  @override
  Widget build(BuildContext context) {
    final borderRadiusObject = containerTheme.shape.borderRadius;
    final borderRadius = borderRadiusObject is BorderRadius ? borderRadiusObject.topLeft.x : 16.0;

    final shape = cutOutSize == null ? containerTheme.shape : CutoutRectangleBorder(
      cutoutSize: cutOutSize!,
      radius: borderRadius,
      side: containerTheme.shape.side,
    );

    return Container(
      decoration: ShapeDecoration(
        color: containerTheme.containerColor,
        shape: shape,
      ),
      clipBehavior: Clip.hardEdge,
      child: Padding(
        padding: containerTheme.padding,
        child: DefaultTextStyle(
          style: TextStyle(color: containerTheme.contentColor),
          child: child,
        ),
      ),
    );
  }
}
