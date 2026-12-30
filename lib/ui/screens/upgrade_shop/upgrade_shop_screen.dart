import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/ui/components/background.dart';
import 'package:cake_baker/ui/components/item_amount_display_row.dart';
import 'package:cake_baker/ui/components/no_intrinsic_height.dart';
import 'package:cake_baker/ui/components/selection_view.dart';
import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_image.dart';
import 'package:cake_baker/ui/screens/manager/screen_manager.dart';
import 'package:cake_baker/ui/screens/manager/screen_type.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/viewmodels/upgrade_shop_viewmodel.dart';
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
    final pages = viewmodel.pages;
    final currentPage = viewmodel.currentPage;
    return Background(
      child: Column(
        spacing: theme.spacing.large,
        children: [
          Text("Upgrade Shop", style: theme.typography.title),
          ValueListenableBuilder<List<Item>>(
            valueListenable: viewmodel.items,
            builder: (context, items, child) {
              return ItemAmountDisplayRow(items: items);
            },
          ),
          Spacer(),
          ListenableBuilder(
            listenable: Listenable.merge([pages, currentPage]),
            builder: (context, child) {
              if (pages.value.isNotEmpty && !pages.value.contains(currentPage.value)) {
                viewmodel.setPage(pages.value.first);
              }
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
