import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/core/hook/int_int_decimal_map_hook.dart';
import 'package:cake_baker/core/hook/int_int_map_hook.dart';
import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/mapper/decimal_mapper.dart';
import 'package:cake_baker/core/upgrade/statistic/upgrade_statistic.dart';
import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:collection/collection.dart';
import 'package:dart_mappable/dart_mappable.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';

part "upgrade_functionality.mapper.dart";
part "price_growth_and_effect_functionality.dart";
part "linear_price_growth_functionality.dart";
part "faster_oven_functionality.dart";
part "auto_oven_functionality.dart";
part "dense_ingredient_functionality.dart";
part "cheaper_ingredient_functionality.dart";

@MappableClass(
  includeCustomMappers: [DecimalMapper()],
  discriminatorKey: "type",
)
sealed class UpgradeFunctionality with UpgradeFunctionalityMappable {
  const UpgradeFunctionality();

  (UpgradeFunctionality, Upgrade) executeFunctionality<U extends UpgradeFunctionality>(
    Upgrade upgrade,
    CakeBakerLogicController controller,
  );

  UpgradeStatistic calculateStatistic(
    Upgrade upgrade,
    CakeBakerLogicController controller,
  ) {
    return NoStatistic();
  }
}
