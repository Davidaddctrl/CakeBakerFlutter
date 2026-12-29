import 'package:material_ui/material_ui.dart';

class AppButtonTheme {
  final RoundedRectangleBorder enabledShape;
  final RoundedRectangleBorder disabledShape;
  final EdgeInsets padding;
  final BoxConstraints boxConstraints;
  final Color enabledContainerColor;
  final Color disabledContainerColor;
  final TextStyle enabledTextStyle;
  final TextStyle disabledTextStyle;
  final Color pressedOverlayColor;
  final Color hoveredOverlayColor;
  final Color focusedOverlayColor;

  const AppButtonTheme({
    required this.enabledShape,
    required this.disabledShape,
    required this.padding,
    required this.boxConstraints,
    required this.enabledContainerColor,
    required this.disabledContainerColor,
    required this.enabledTextStyle,
    required this.disabledTextStyle,
    required this.pressedOverlayColor,
    required this.hoveredOverlayColor,
    required this.focusedOverlayColor,
  });
}