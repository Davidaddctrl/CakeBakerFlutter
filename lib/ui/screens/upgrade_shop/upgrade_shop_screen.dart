import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/ui/components/background.dart';
import 'package:cake_baker/ui/components/item_amount_display_row.dart';
import 'package:cake_baker/ui/components/no_intrinsic_height.dart';
import 'package:cake_baker/ui/components/selection_view.dart';
import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_image.dart';
import 'package:cake_baker/ui/components/themable_scrollview.dart';
import 'package:cake_baker/ui/screens/manager/screen_manager.dart';
import 'package:cake_baker/ui/screens/manager/screen_type.dart';
import 'package:cake_baker/ui/screens/upgrade_shop/upgrade_display.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/viewmodels/upgrade_shop_viewmodel.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class UpgradeShopScreen extends StatelessWidget {
  const UpgradeShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final viewmodel = context.watch<UpgradeShopViewmodel>();
    final screens = context.watch<ScreenManager>();
    final upgrades = viewmodel.upgrades;
    final cakes = viewmodel.cakes;
    final pages = viewmodel.pages;
    final currentPage = viewmodel.currentPage;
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
                child: Text("Upgrade Shop", style: theme.typography.title),
              ),
            ],
          ),
          ValueListenableBuilder<List<Item>>(
            valueListenable: viewmodel.items,
            builder: (context, items, child) {
              return ItemAmountDisplayRow(items: items);
            },
          ),
          ListenableBuilder(
            listenable: Listenable.merge([upgrades, cakes, currentPage]),
            builder: (context, child) {
              return Expanded(
                child: ThemableScrollView(
                  sideSpace: theme.spacing.large,
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: theme.spacing.large,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: upgrades.value
                        .where((upgrade) => upgrade.pageId == currentPage.value)
                        .map((upgrade) {
                          final cake = cakes.value[upgrade.cakeTier];
                          return UpgradeDisplay(
                            upgrade: upgrade,
                            upgradeStatistic: viewmodel.calculateStatistic(
                              upgrade,
                            ),
                            cakeName: cake?.name ?? "Unknown Cake",
                            cakeAmount: cake?.amount ?? Decimal.zero,
                            onBuy: () {
                              viewmodel.buyUpgrade(upgrade.upgradeId);
                            },
                          );
                        })
                        .toList(),
                  ),
                ),
              );
            },
          ),
          ListenableBuilder(
            listenable: Listenable.merge([pages, currentPage]),
            builder: (context, child) {
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: theme.spacing.medium,
                  children: [
                    ThemableButton(
                      onPressed: () {
                        screens.show(CakeBakerScreen.ingredientShopScreen);
                      },
                      buttonTheme: theme.buttons.transparent,
                      child: ThemableImage(
                        "ingredient_shop",
                        width: theme.sizes.largeImageButtonWidth,
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                    Expanded(
                      child: NoIntrinsicHeight(
                        child: SelectionView(
                          options: pages.value,
                          selectedOption: currentPage.value,
                          scrollSideSpace:
                              theme.containers.primaryLargeScaled.padding.right,
                          selectOption: (option) {
                            viewmodel.setPage(option);
                          },
                        ),
                      ),
                    ),
                    ThemableButton(
                      onPressed: () {
                        screens.show(CakeBakerScreen.kitchenScreen);
                      },
                      buttonTheme: theme.buttons.transparent,
                      child: ThemableImage(
                        "oven",
                        width: theme.sizes.largeImageButtonWidth,
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
