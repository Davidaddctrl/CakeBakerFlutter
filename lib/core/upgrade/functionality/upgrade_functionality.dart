import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/upgrade/statistic/upgrade_statistic.dart';
import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:collection/collection.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';

part "effect_functionality.dart";
part "price_growth_functionality.dart";
part "price_growth_and_effect_functionality.dart";
part "linear_price_growth_functionality.dart";
part "faster_oven_functionality.dart";
part "auto_oven_functionality.dart";
part "dense_ingredient_functionality.dart";
part "cheaper_ingredient_functionality.dart";

sealed class UpgradeFunctionality<T extends UpgradeFunctionality<T>> {
  const UpgradeFunctionality();

  (T, Upgrade<U>) executeFunctionality<U extends UpgradeFunctionality<U>>(
    Upgrade<U> upgrade,
    CakeBakerLogicController controller,
  );

  UpgradeStatistic calculateStatistic(Upgrade upgrade, CakeBakerLogicController controller) {
    return NoStatistic();
  }
}
