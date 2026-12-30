import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/ui/components/background.dart';
import 'package:cake_baker/ui/components/item_amount_display_row.dart';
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
        ],
      ),
    );
  }
}
