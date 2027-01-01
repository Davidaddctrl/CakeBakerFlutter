import 'package:cake_baker/core/upgrade/statistic/upgrade_statistic.dart';
import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_image.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/utils/format.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

class UpgradeDisplay extends StatelessWidget {
  final Upgrade upgrade;
  final UpgradeStatistic upgradeStatistic;
  final String cakeName;
  final Decimal cakeAmount;
  final VoidCallback onBuy;

  const UpgradeDisplay({
    super.key,
    required this.upgrade,
    required this.upgradeStatistic,
    required this.cakeName,
    required this.cakeAmount,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final levelText = upgrade.maxLevel == null
        ? "Level ${upgrade.level}"
        : "Level ${upgrade.level} / ${upgrade.maxLevel}";
    return SizedBox(
      width: theme.sizes.upgradeDisplayWidth,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: theme.padding.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(),
            Text(
              upgrade.name,
              style: theme.typography.smallBody,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: theme.spacing.large),
            ThemableImage(upgrade.imageId, height: theme.sizes.upgradeDisplayImageHeight, fit: BoxFit.fitHeight),
            SizedBox(height: theme.spacing.large),
            Text(
              upgrade.level == upgrade.maxLevel ? "Maxed" : levelText,
              style: theme.typography.smallBody,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: theme.spacing.medium),
            Text(
              upgrade.level == upgrade.maxLevel
                  ? " "
                  : "${formatEng(upgrade.price)} $cakeName",
              style: theme.typography.smallBody,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: theme.spacing.large),
            Text(
              upgradeStatistic.getLabel(
                theme,
                upgrade,
              ),
              style: theme.typography.smallBody,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: theme.spacing.medium),
            Text(
              upgradeStatistic.getChange(
                theme,
                upgrade,
              ),
              style: theme.typography.smallBody,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: theme.spacing.large),
            SizedBox(
              width: theme.sizes.upgradeDisplayButtonWidth,
              child: ThemableButton(
                onPressed: onBuy,
                buttonTheme: theme.buttons.primaryLargeScaled,
                enabled: cakeAmount >= upgrade.price && upgrade.level != upgrade.maxLevel,
                child: Text("Buy"),
              ),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
