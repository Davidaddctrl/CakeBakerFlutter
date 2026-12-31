import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_container.dart';
import 'package:cake_baker/ui/components/themable_image.dart';
import 'package:cake_baker/ui/components/themable_switch_button.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/utils/format.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

class InfoPanel extends StatelessWidget {
  final int customerSatisfaction;
  final Decimal currentCakeSalePrice;
  final bool autoOvenEnabled;
  final bool autoOvenUnlocked;
  final void Function(bool) setAutoOvenEnabled;
  final VoidCallback onNavigateToUpgradeShop;

  const InfoPanel({
    super.key,
    required this.customerSatisfaction,
    required this.currentCakeSalePrice,
    required this.autoOvenEnabled,
    required this.autoOvenUnlocked,
    required this.setAutoOvenEnabled,
    required this.onNavigateToUpgradeShop,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final upgradeShopImage = theme.getImage("upgrade_shop");
    final upgradeShopSize = Size(
      upgradeShopImage.image.width.toDouble(),
      upgradeShopImage.image.height.toDouble(),
    );
    final cutOutSize = Size(
      theme.sizes.largeImageButtonWidth +
          theme.spacing.medium +
          theme.buttons.transparent.padding.horizontal,
      (upgradeShopSize.height /
              upgradeShopSize.width *
              theme.sizes.largeImageButtonWidth) +
          theme.buttons.transparent.padding.vertical +
          theme.spacing.medium,
    );
    final customerSatisfactionLevel = (customerSatisfaction.toDouble() / 20.0)
        .ceil();

    return Expanded(
      child: Stack(
        children: [
          Positioned.fill(
            child: ThemableContainer(
              containerTheme: theme.containers.primaryLargeScaled,
              cutOutSize: cutOutSize,
              child: Column(
                children: [
                  Text(
                    "Info",
                    style: theme.typography.subtitle.merge(
                      TextStyle(decoration: TextDecoration.underline),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: theme.spacing.large),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        "Customer\nSatisfaction",
                        style: theme.typography.smallBody,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(width: theme.spacing.large),
                      Text(
                        "$customerSatisfaction%",
                        style: theme.typography.smallBody,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(width: theme.spacing.large),
                      ThemableImage(
                        switch (customerSatisfactionLevel) {
                          1 => "face_sad",
                          2 => "face_neutral_sad",
                          3 => "face_neutral",
                          4 => "face_medium",
                          5 => "face_happy",
                          int() => throw UnimplementedError(),
                        },
                        height: theme.sizes.satisfactionIconHeight,
                        fit: BoxFit.fitHeight,
                      ),
                    ],
                  ),
                  SizedBox(height: theme.spacing.large),
                  Text(
                    "Cake Sale Price",
                    style: theme.typography.smallBody.merge(
                      TextStyle(decoration: TextDecoration.underline),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "\$${formatEng(currentCakeSalePrice)}",
                    style: theme.typography.largeBody,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: theme.spacing.large),
                  Text(
                    "Auto Oven",
                    style: theme.typography.smallBody.merge(
                      TextStyle(decoration: TextDecoration.underline),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: theme.spacing.medium),
                  ThemableSwitchButton(
                    value: autoOvenEnabled,
                    onText: "On",
                    offText: "Off",
                    textStyle: theme.typography.verySmallBody,
                    enabled: autoOvenUnlocked,
                    switchButtonTheme: theme.switchButtonTheme,
                    onClick: (enabled) {
                      setAutoOvenEnabled(enabled);
                    },
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: ThemableButton(
              onPressed: onNavigateToUpgradeShop,
              buttonTheme: theme.buttons.transparent,
              child: RawImage(
                image: upgradeShopImage.image,
                width: theme.sizes.largeImageButtonWidth,
                fit: BoxFit.fitWidth,
                filterQuality: upgradeShopImage.filterQuality,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
