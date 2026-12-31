import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/logic/economy.dart';
import 'package:cake_baker/core/logic/oven.dart';
import 'package:cake_baker/core/oven_state.dart';
import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:cake_baker/utils/combined_value_notifier.dart';
import 'package:cake_baker/utils/derived_value_notifier.dart';
import 'package:collection/collection.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class OvenRepository {
  final ValueNotifier<List<Ingredient>> ingredients;
  final ValueNotifier<List<Item>> items;
  final ValueNotifier<List<Upgrade>> upgrades;

  OvenRepository({
    required this.ingredients,
    required this.items,
    required this.upgrades,
  });

  final ovenState = ValueNotifier<OvenState>(
    OvenState(selectedCake: 1, ovenProgress: 0),
  );

  late final DerivedValueNotifier<(List<Ingredient>, OvenState), bool>
  canBakeCurrentCake = DerivedValueNotifier(
    CombinedValueNotifier<List<Ingredient>, OvenState>(ingredients, ovenState),
    (values) {
      final (ingredients, ovenState) = values;

      return ovenState.currentlyBakingCake == null &&
          Oven.canBake(ovenState.selectedCake, ingredients);
    },
  );

  late final DerivedValueNotifier<(List<Item>, OvenState), Decimal>
  currentCakeSalePrice = DerivedValueNotifier(
    CombinedValueNotifier<List<Item>, OvenState>(items, ovenState),
    (values) {
      final (items, ovenState) = values;
      final cake = items.whereType<Cake>().firstWhereOrNull(
        (cake) => cake.tier == ovenState.selectedCake,
      );

      if (cake == null) return Decimal.zero;

      final ingredients = items.whereType<Ingredient>().toList();

      return Economy.calculateFullCakePrice(
        cake.baseSalePrice,
        cake.tier,
        ingredients,
      );
    },
  );

  OvenState getOvenState() => ovenState.value;

  void updateOvenState(OvenState ovenState) => this.ovenState.value = ovenState;

  late final bakeTime = DerivedValueNotifier<List<Upgrade>, Duration>(
    upgrades,
    (upgrades) {
      final fasterOven = upgrades.firstWhereOrNull(
        (upgrade) => upgrade.upgradeId == "faster_oven",
      );
      if (fasterOven == null) return Duration(seconds: 5);

      return Duration(seconds: 5) -
          Duration(milliseconds: fasterOven.level * 100);
    },
  );

  Duration getBakeTime() => bakeTime.value;

  late final autoOvenEnabled = DerivedValueNotifier<List<Upgrade>, bool>(
    upgrades,
        (upgrades) {
      final result = Oven.getAutoOven(upgrades);
      if (result == null) return false;
      final (autoOven, functionality) = result;
      return functionality.enabled;
    },
  );

  late final autoOvenUnlocked = DerivedValueNotifier<List<Upgrade>, bool>(
    upgrades,
        (upgrades) {
      final result = Oven.getAutoOven(upgrades);
      if (result == null) return false;
      final (autoOven, functionality) = result;
      return autoOven.level == 1;
    },
  );

  void dispose() {
    bakeTime.dispose();
    ovenState.dispose();
  }
}
