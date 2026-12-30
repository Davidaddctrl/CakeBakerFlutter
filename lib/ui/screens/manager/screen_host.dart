import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/ui/screens/ingredient_shop/ingredient_shop_screen.dart';
import 'package:cake_baker/ui/screens/kitchen/kitchen_screen.dart';
import 'package:cake_baker/ui/screens/manager/screen_type.dart';
import 'package:cake_baker/ui/screens/menu/menu_screen.dart';
import 'package:cake_baker/ui/screens/upgrade_shop/upgrade_shop_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ScreenHost extends StatelessWidget {
  const ScreenHost({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CakeBakerLogicController>();
    return ListenableBuilder(
      listenable: controller.screens,
      builder: (context, child) {
        switch (controller.screens.currentScreen) {
          case CakeBakerScreen.menuScreen:
            return MenuScreen();
          case CakeBakerScreen.kitchenScreen:
            return KitchenScreen();
          case CakeBakerScreen.ingredientShopScreen:
            return IngredientShopScreen();
          case CakeBakerScreen.upgradeShopScreen:
            return UpgradeShopScreen();
        }
      },
    );
  }
}
