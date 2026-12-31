import 'package:material_ui/material_ui.dart';

class AppSwitchButtonTheme {
  final double height;
  final RoundedRectangleBorder enabledShape;
  final RoundedRectangleBorder disabledShape;
  final Color containerColor;
  final Color disabledContainerColor;
  final Color offSelectedContainerColor;
  final Color offUnselectedContainerColor;
  final Color offSelectedTextColor;
  final Color offUnselectedTextColor;
  final Color onSelectedContainerColor;
  final Color onUnselectedContainerColor;
  final Color onSelectedTextColor;
  final Color onUnselectedTextColor;
  final Color pressedOverlayColor;
  final Color hoveredOverlayColor;
  final Color focusedOverlayColor;

  const AppSwitchButtonTheme({
    required this.height,
    required this.enabledShape,
    required this.disabledShape,
    required this.containerColor,
    required this.disabledContainerColor,
    required this.offSelectedContainerColor,
    required this.offUnselectedContainerColor,
    required this.offSelectedTextColor,
    required this.offUnselectedTextColor,
    required this.onSelectedContainerColor,
    required this.onUnselectedContainerColor,
    required this.onSelectedTextColor,
    required this.onUnselectedTextColor,
    required this.pressedOverlayColor,
    required this.hoveredOverlayColor,
    required this.focusedOverlayColor,
  });
}
