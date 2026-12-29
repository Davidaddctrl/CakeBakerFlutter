import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/ui/components/item_amount_display.dart';
import 'package:cake_baker/ui/components/themable_scrollview.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:material_ui/material_ui.dart';

class ItemAmountDisplayRow extends StatelessWidget {
  final List<Item> items;

  const ItemAmountDisplayRow({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    return ThemableScrollView(
      sideSpace: theme.spacing.large,
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: theme.spacing.large,
        children: items.map((item) {
          return ItemAmountDisplay(item: item);
        }).toList(),
      ),
    );
  }
}