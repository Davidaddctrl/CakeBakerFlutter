import 'package:cake_baker/ui/theme/app_theme.dart';
import 'package:cake_baker/ui/theme/theme_manager.dart';
import 'package:material_ui/material_ui.dart';

class AppThemeProvider
    extends InheritedNotifier<ThemeManager> {

  const AppThemeProvider({
    super.key,
    required ThemeManager manager,
    required super.child,
  }) : super(notifier: manager);

  static AppTheme of(BuildContext context) {
    final provider = context.dependOnInheritedWidgetOfExactType<
        AppThemeProvider>();

    assert(provider != null, 'AppThemeProvider not found');

    return provider!.notifier!.current;
  }
}
