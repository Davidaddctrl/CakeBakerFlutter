import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_container.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/utils/format.dart';
import 'package:cake_baker/utils/get_asset_image_size.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

class InfoPanel extends StatelessWidget {
  final Size? upgradeShopSize;
  final int customerSatisfaction;
  final Decimal currentCakeSalePrice;

  const InfoPanel({
    super.key,
    required this.upgradeShopSize,
    required this.customerSatisfaction,
    required this.currentCakeSalePrice,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final cutOutSize = upgradeShopSize == null
        ? Size.zero
        : Size(
            theme.sizes.largeImageButtonWidth +
                theme.spacing.medium +
                theme.buttons.image.padding.horizontal,
            (upgradeShopSize!.height /
                    upgradeShopSize!.width *
                    theme.sizes.largeImageButtonWidth) +
                theme.buttons.image.padding.vertical +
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
                      Image.asset(
                        switch (customerSatisfactionLevel) {
                          1 => "assets/images/face_sad.png",
                          2 => "assets/images/face_neutral_sad.png",
                          3 => "assets/images/face_neutral.png",
                          4 => "assets/images/face_medium.png",
                          5 => "assets/images/face_happy.png",
                          int() => throw UnimplementedError(),
                        },
                        height: theme.sizes.satisfactionIconHeight,
                        fit: BoxFit.fitHeight,
                        filterQuality: FilterQuality.none,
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
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: ThemableButton(
              onPressed: () {},
              buttonTheme: theme.buttons.image,
              child: Image.asset(
                "assets/images/upgrade_shop.png",
                width: theme.sizes.largeImageButtonWidth,
                fit: BoxFit.fitWidth,
                filterQuality: FilterQuality.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
