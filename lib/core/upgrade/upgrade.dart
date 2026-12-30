import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/core/upgrade/functionality/upgrade_functionality.dart';
import 'package:decimal/decimal.dart';

//Order of functionality application: level, direct effect, price growth
class Upgrade<T extends UpgradeFunctionality<T>> {
  final String upgradeId;
  final String name;
  final Decimal price;
  final int cakeTier;
  final int level;
  final T functionality;

  const Upgrade({
    required this.upgradeId,
    required this.name,
    required this.price,
    required this.cakeTier,
    required this.level,
    required this.functionality,
  });

  Upgrade<T> copyWith({
    String? upgradeId,
    String? name,
    Decimal? price,
    int? cakeTier,
    int? level,
    T? functionality,
  }) {
    return Upgrade(
      upgradeId: upgradeId ?? this.upgradeId,
      name: name ?? this.name,
      price: price ?? this.price,
      cakeTier: cakeTier ?? this.cakeTier,
      level: level ?? this.level,
      functionality: functionality ?? this.functionality,
    );
  }

  Upgrade<T> applyFunctionality(CakeBakerLogicController controller) {
    final (newFunctionality, newUpgrade) = functionality.executeFunctionality(
      this,
      controller,
    );
    return newUpgrade.copyWith(functionality: newFunctionality);
  }
}
