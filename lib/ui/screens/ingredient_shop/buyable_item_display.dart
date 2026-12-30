import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_container.dart';
import 'package:cake_baker/ui/components/themable_image.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/utils/format.dart';
import 'package:material_ui/material_ui.dart';

class BuyableItemDisplay extends StatelessWidget {
  final Ingredient ingredient;
  final bool canBuy;
  final VoidCallback buy;

  const BuyableItemDisplay({super.key, required this.ingredient, required this.canBuy, required this.buy});

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    return Padding(
      padding: EdgeInsets.all(theme.padding.large),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: theme.spacing.medium,
        children: [
          ThemableImage(
            ingredient.imageId,
            height: theme.sizes.buyableItemHeight,
            fit: BoxFit.fitHeight,
          ),
          ConstrainedBox(
            constraints: BoxConstraints(minWidth: theme.sizes.priceTagMinWidth),
            child: ThemableContainer(
              containerTheme:
              theme.containers.primarySmallScaled,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ingredient.name,
                    style: theme.typography.verySmallBody,
                  ),
                  Text(
                    "\$${formatEng(ingredient.price)}",
                    style: theme.typography.mediumBody,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            width: theme.sizes.buyButtonWidth,
            child: ThemableButton(
              onPressed: buy,
              buttonTheme: theme.buttons.primaryLargeScaled,
              enabled: canBuy,
              child: Text("Buy"),
            ),
          ),
        ],
      ),
    );
  }

}
