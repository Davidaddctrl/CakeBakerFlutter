import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/core/oven_state.dart';
import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_progressbar.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:material_ui/material_ui.dart';

class OvenPanel extends StatelessWidget {
  final OvenState ovenState;
  final bool canBake;
  final double bakeTimeSeconds;
  final bool ovenRunning;
  final void Function() onBake;
  final void Function() onNavigateToIngredientShop;

  const OvenPanel({
    super.key,
    required this.ovenState,
    required this.canBake,
    required this.bakeTimeSeconds,
    required this.ovenRunning,
    required this.onBake,
    required this.onNavigateToIngredientShop,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final secondsRemaining = (1 - ovenState.ovenProgress) * bakeTimeSeconds;
    return SizedBox(
      width:
          theme.sizes.largeImageButtonWidth +
          theme.buttons.image.padding.left +
          theme.buttons.image.padding.right,
      child: Column(
        spacing: theme.spacing.medium,
        children: [
          ThemableProgressbar(
            progress: ovenState.ovenProgress,
            running: ovenRunning,
            label: "${secondsRemaining.toStringAsFixed(1)} seconds remaining",
            progressbarTheme: theme.progressbarTheme,
            progressAnimationDuration: CakeBakerLogicController.tickRate,
          ),
          ThemableButton(
            onPressed: onBake,
            buttonTheme: theme.buttons.image,
            enabled: canBake,
            child: Image.asset(
              "assets/images/oven.png",
              width: theme.sizes.largeImageButtonWidth,
              fit: BoxFit.fitWidth,
              filterQuality: FilterQuality.none,
            ),
          ),
          Spacer(),
          ThemableButton(
            onPressed: onNavigateToIngredientShop,
            buttonTheme: theme.buttons.image,
            child: Image.asset(
              "assets/images/ingredient_shop.png",
              width: theme.sizes.largeImageButtonWidth,
              fit: BoxFit.fitWidth,
              filterQuality: FilterQuality.none,
            ),
          ),
        ],
      ),
    );
  }
}
