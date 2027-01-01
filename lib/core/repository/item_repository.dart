import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/utils/derived_value_notifier.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

class ItemRepository {
  final items = ValueNotifier<List<Item>>([]);

  late final DerivedValueNotifier<List<Item>, Money> money =
      DerivedValueNotifier(
        items,
        (items) =>
            items.whereType<Money>().firstOrNull ??
            Money(
              itemId: "money",
              name: "Money",
              imageId: "money",
              useSmallImage: true,
              amount: Decimal.zero,
            ),
      );

  late final DerivedValueNotifier<List<Item>, Map<int, Cake>> cakes =
      DerivedValueNotifier(items, (items) {
        final cakesList = items.whereType<Cake>();
        return {for (final cake in cakesList) cake.tier: cake};
      });

  late final DerivedValueNotifier<List<Item>, List<Ingredient>> ingredients =
      DerivedValueNotifier(
        items,
        (items) => items.whereType<Ingredient>().toList(),
      );

  List<Item> getItems() => items.value;

  void setItems(List<Item> items) => this.items.value = items;
  void updateItem(Item item) => setItems(
    items.value
        .map((thisItem) => thisItem.itemId == item.itemId ? item : thisItem)
        .toList(),
  );

  void updateItems(List<Item> itemsToUpdate) {
    final updatedItems = [...items.value];

    for (final item in itemsToUpdate) {
      final index = updatedItems.indexWhere(
        (thisItem) => thisItem.itemId == item.itemId,
      );

      if (index != -1) {
        updatedItems[index] = item;
      }
    }

    setItems(updatedItems);
  }

  void dispose() {
    items.dispose();
  }
}
