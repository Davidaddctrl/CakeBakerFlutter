import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/ui/components/background.dart';
import 'package:cake_baker/ui/components/item_amount_display_row.dart';
import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_container.dart';
import 'package:cake_baker/ui/screens/ingredient_shop/buyable_item_display.dart';
import 'package:cake_baker/ui/screens/manager/screen_manager.dart';
import 'package:cake_baker/ui/screens/manager/screen_type.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/utils/format.dart';
import 'package:cake_baker/viewmodels/ingredient_shop_viewmodel.dart';
import 'package:cake_baker/viewmodels/kitchen_viewmodel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class IngredientShopScreen extends StatelessWidget {
  const IngredientShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final screens = context.watch<ScreenManager>();
    final viewmodel = context.watch<IngredientShopViewmodel>();
    final ingredients = viewmodel.ingredients;
    final money = viewmodel.money;
    return Background(
      child: Column(
        spacing: theme.spacing.large,
        children: [
          Text("Ingredient Shop", style: theme.typography.title),
          ValueListenableBuilder<List<Item>>(
            valueListenable: viewmodel.items,
            builder: (context, items, child) {
              return ItemAmountDisplayRow(items: items);
            },
          ),
          ListenableBuilder(
            listenable: Listenable.merge([money, ingredients]),
            builder: (context, child) {
              return Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: theme.spacing.medium,
                  children: ingredients.value.map((ingredient) {
                    return BuyableItemDisplay(ingredient: ingredient, canBuy: ingredient.price <= money.value.amount, buy: () {
                      viewmodel.buyIngredient(ingredient.name);
                    });
                  }).toList(),
                ),
              );
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ThemableButton(
                onPressed: () {
                  screens.show(CakeBakerScreen.kitchenScreen);
                },
                buttonTheme: theme.buttons.image,
                child: Image.asset(
                  "assets/images/oven.png",
                  width: theme.sizes.largeImageButtonWidth,
                  fit: BoxFit.fitWidth,
                  filterQuality: FilterQuality.none,
                ),
              ),
              ThemableButton(
                onPressed: () {},
                buttonTheme: theme.buttons.image,
                child: Image.asset(
                  "assets/images/upgrade_shop.png",
                  width: theme.sizes.largeImageButtonWidth,
                  fit: BoxFit.fitWidth,
                  filterQuality: FilterQuality.none,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
