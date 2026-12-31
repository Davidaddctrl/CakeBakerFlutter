import 'package:cake_baker/ui/theme/app_switch_button_theme.dart';
import 'package:material_ui/material_ui.dart';

class ThemableSwitchButton extends StatelessWidget {
  final bool value;
  final String onText;
  final String offText;
  final bool enabled;
  final TextStyle textStyle;
  final AppSwitchButtonTheme switchButtonTheme;
  final void Function(bool) onClick;

  const ThemableSwitchButton({
    super.key,
    required this.value,
    required this.onText,
    required this.offText,
    required this.textStyle,
    this.enabled = true,
    required this.switchButtonTheme,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    final isOffSelected = !value && enabled;
    final isOnSelected = value && enabled;

    return Material(
      color: enabled
          ? switchButtonTheme.containerColor
          : switchButtonTheme.disabledContainerColor,
      shape: enabled
          ? switchButtonTheme.enabledShape
          : switchButtonTheme.disabledShape,
      clipBehavior: Clip.hardEdge,
      animateColor: false,
      animationDuration: Duration.zero,
      child: InkWell(
        onTap: enabled ? () => onClick(!value) : null,
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.pressed)) {
            return switchButtonTheme.pressedOverlayColor;
          }

          if (states.contains(WidgetState.hovered)) {
            return switchButtonTheme.hoveredOverlayColor;
          }

          if (states.contains(WidgetState.focused)) {
            return switchButtonTheme.focusedOverlayColor;
          }

          return null;
        }),
        hoverDuration: Duration(milliseconds: 50),
        child: SizedBox(
          height: switchButtonTheme.height,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Ink(
                  color: isOffSelected
                      ? switchButtonTheme.offSelectedContainerColor
                      : switchButtonTheme.offUnselectedContainerColor,
                  child: Center(
                    child: Text(
                      offText,
                      style: textStyle.copyWith(
                        color: isOffSelected
                            ? switchButtonTheme.offSelectedTextColor
                            : switchButtonTheme.offUnselectedTextColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Ink(
                  color: isOnSelected
                      ? switchButtonTheme.onSelectedContainerColor
                      : switchButtonTheme.onUnselectedContainerColor,
                  child: Center(
                    child: Text(
                      onText,
                      style: textStyle.copyWith(
                        color: isOnSelected
                            ? switchButtonTheme.onSelectedTextColor
                            : switchButtonTheme.onUnselectedTextColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
