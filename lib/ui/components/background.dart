import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:material_ui/material_ui.dart';

class Background extends StatelessWidget {
  final Widget child;

  const Background({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    return SizedBox.expand(
      child: Material(
        color: theme.backgroundColor,
        child: Padding(
          padding: EdgeInsets.all(theme.padding.large),
          child: DefaultTextStyle(
            style: TextStyle(color: theme.onBackground),
            child: child,
          ),
        ),
      ),
    );
  }
}
