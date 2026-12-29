import 'package:cake_baker/ui/theme/app_button_theme.dart';
import 'package:material_ui/material_ui.dart';

class ThemableButton extends StatelessWidget {
  final VoidCallback onPressed;
  final AppButtonTheme buttonTheme;
  final bool enabled;
  final Widget child;

  const ThemableButton({
    super.key,
    required this.onPressed,
    required this.buttonTheme,
    this.enabled = true,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: buttonTheme.boxConstraints,
      child: Material(
        color: enabled
            ? buttonTheme.enabledContainerColor
            : buttonTheme.disabledContainerColor,
        shape: enabled ? buttonTheme.enabledShape : buttonTheme.disabledShape,
        clipBehavior: Clip.hardEdge,
        animateColor: false,
        animationDuration: Duration.zero,
        child: InkWell(
          onTap: enabled ? onPressed : null,
          splashFactory: NoSplash.splashFactory,
          overlayColor: WidgetStateProperty.resolveWith<Color?>(
                (states) {
              if (states.contains(WidgetState.pressed)) {
                return buttonTheme.pressedOverlayColor;
              }

              if (states.contains(WidgetState.hovered)) {
                return buttonTheme.hoveredOverlayColor;
              }

              if (states.contains(WidgetState.focused)) {
                return buttonTheme.focusedOverlayColor;
              }

              return null;
            },
          ),
          hoverDuration: Duration(milliseconds: 50),
          child: DefaultTextStyle(
            style: enabled
                ? buttonTheme.enabledTextStyle
                : buttonTheme.disabledTextStyle,
            textAlign: TextAlign.center,
            child: Padding(padding: buttonTheme.padding, child: child),
          ),
        ),
      ),
    );
  }
}