import 'package:material_ui/material_ui.dart';

class AppProgressbarTheme {
  final double minHeight;
  final RoundedRectangleBorder shape;
  final Color backgroundColor;
  final Color fillColor;
  final TextStyle textStyle;

  const AppProgressbarTheme({
    required this.minHeight,
    required this.shape,
    required this.backgroundColor,
    required this.fillColor,
    required this.textStyle
  });
}
