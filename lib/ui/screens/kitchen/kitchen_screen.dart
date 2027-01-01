import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/ui/components/background.dart';
import 'package:cake_baker/ui/components/item_amount_display_row.dart';
import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_image.dart';
import 'package:cake_baker/ui/screens/kitchen/info_panel.dart';
import 'package:cake_baker/ui/screens/kitchen/orders_panel.dart';
import 'package:cake_baker/ui/screens/kitchen/oven_panel.dart';
import 'package:cake_baker/ui/screens/kitchen/recipe_panel.dart';
import 'package:cake_baker/ui/screens/manager/screen_manager.dart';
import 'package:cake_baker/ui/screens/manager/screen_type.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/utils/in_seconds_double.dart';
import 'package:cake_baker/viewmodels/kitchen_viewmodel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class KitchenScreen extends StatelessWidget {
  const KitchenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final screens = context.watch<ScreenManager>();
    final viewmodel = context.watch<KitchenViewmodel>();
    final cakes = viewmodel.cakes;
    final ingredients = viewmodel.ingredients;
    final ovenState = viewmodel.ovenState;
    final canBake = viewmodel.canBake;
    final orders = viewmodel.orders;
    final remainingTimeUntilNextOrder = viewmodel.remainingTimeUntilNextOrder;
    final customerSatisfaction = viewmodel.customerSatisfaction;
    final currentCakeSalePrice = viewmodel.currentCakeSalePrice;
    final ovenBakeTime = viewmodel.ovenBakeTime;
    final autoOvenEnabled = viewmodel.autoOvenEnabled;
    final autoOvenUnlocked = viewmodel.autoOvenUnlocked;
    return Background(
      child: Column(
        spacing: theme.spacing.large,
        children: [
          Stack(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: ThemableButton(
                  onPressed: () => screens.show(CakeBakerScreen.menuScreen),
                  buttonTheme: theme.buttons.transparentCircular,
                  child: ThemableImage(
                    "hamburger",
                    width: theme.sizes.hamburgerButtonWidth,
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Text("Kitchen", style: theme.typography.title),
              ),
            ],
          ),
          ValueListenableBuilder<List<Item>>(
            valueListenable: viewmodel.items,
            builder: (context, items, child) {
              return ItemAmountDisplayRow(items: items);
            },
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: theme.spacing.medium,
              children: [
                ListenableBuilder(
                  listenable: Listenable.merge([
                    ovenState,
                    canBake,
                    ovenBakeTime,
                  ]),
                  builder: (context, child) {
                    return OvenPanel(
                      ovenState: ovenState.value,
                      canBake: canBake.value,
                      bakeTimeSeconds: ovenBakeTime.value.inSecondsExact,
                      ovenRunning: ovenState.value.currentlyBakingCake != null,
                      onBake: viewmodel.bake,
                      onNavigateToIngredientShop: () {
                        screens.show(CakeBakerScreen.ingredientShopScreen);
                      },
                    );
                  },
                ),

                ListenableBuilder(
                  listenable: Listenable.merge([cakes, ingredients, ovenState]),
                  builder: (context, child) {
                    return RecipePanel(
                      cakes: cakes.value,
                      ingredients: ingredients.value,
                      selectedCake: ovenState.value.selectedCake,
                      setSelectedCake: viewmodel.setSelectedCake,
                    );
                  },
                ),
                ListenableBuilder(
                  listenable: Listenable.merge([
                    cakes,
                    orders,
                    remainingTimeUntilNextOrder,
                  ]),
                  builder: (context, child) {
                    return OrdersPanel(
                      cakes: cakes.value,
                      orders: orders.value,
                      remainingTimeUntilNextOrder:
                          remainingTimeUntilNextOrder.value,
                      fulfillOrder: viewmodel.fulfillOrder,
                    );
                  },
                ),
                ListenableBuilder(
                  listenable: Listenable.merge([
                    customerSatisfaction,
                    currentCakeSalePrice,
                    autoOvenEnabled,
                    autoOvenUnlocked,
                  ]),
                  builder: (context, child) {
                    return InfoPanel(
                      customerSatisfaction: customerSatisfaction.value,
                      currentCakeSalePrice: currentCakeSalePrice.value,
                      autoOvenEnabled: autoOvenEnabled.value,
                      autoOvenUnlocked: autoOvenUnlocked.value,
                      setAutoOvenEnabled: (enabled) {
                        viewmodel.setAutoOvenEnabled(enabled);
                      },
                      onNavigateToUpgradeShop: () {
                        screens.show(CakeBakerScreen.upgradeShopScreen);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
