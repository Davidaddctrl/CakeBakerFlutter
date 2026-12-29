import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:decimal/decimal.dart';

//Order of functionality application: level, direct effect, price growth
class Upgrade<T extends UpgradeFunctionality<T>> {
  final String name;
  final Decimal price;
  final int cakeTier;
  final int level;
  final T functionality;

  const Upgrade({
    required this.name,
    required this.price,
    required this.cakeTier,
    required this.level,
    required this.functionality,
  });

  Upgrade<T> copyWith({
    String? name,
    Decimal? price,
    int? cakeTier,
    int? level,
    T? functionality,
  }) {
    return Upgrade(
      name: name ?? this.name,
      price: price ?? this.price,
      cakeTier: cakeTier ?? this.cakeTier,
      level: level ?? this.level,
      functionality: functionality ?? this.functionality,
    );
  }
}

sealed class UpgradeFunctionality<T extends UpgradeFunctionality<T>> {
  const UpgradeFunctionality();

  (T, Upgrade<U>) executeFunctionality<U extends UpgradeFunctionality<U>>(
    Upgrade<U> upgrade,
    CakeBakerLogicController controller,
  );
}

abstract class EffectFunctionality<T extends EffectFunctionality<T>>
    extends UpgradeFunctionality<T> {
  const EffectFunctionality();
}

abstract class PriceGrowthFunctionality<T extends PriceGrowthFunctionality<T>>
    extends UpgradeFunctionality<T> {
  const PriceGrowthFunctionality();
}

class PriceGrowthAndEffectFunctionality<
  E extends EffectFunctionality<E>,
  P extends PriceGrowthFunctionality<P>
>
    extends UpgradeFunctionality<PriceGrowthAndEffectFunctionality<E, P>> {
  final E effect;
  final P priceGrowth;

  const PriceGrowthAndEffectFunctionality({
    required this.effect,
    required this.priceGrowth,
  });

  @override
  (PriceGrowthAndEffectFunctionality<E, P>, Upgrade<U>) executeFunctionality<
    U extends UpgradeFunctionality<U>
  >(Upgrade<U> upgrade, CakeBakerLogicController controller) {
    final (newEffectFunctionality, effectUpgrade) = effect.executeFunctionality(
      upgrade,
      controller,
    );
    final (newPriceGrowthFunctionality, newUpgrade) = priceGrowth
        .executeFunctionality(effectUpgrade, controller);

    return (
      PriceGrowthAndEffectFunctionality<E, P>(
        effect: newEffectFunctionality,
        priceGrowth: newPriceGrowthFunctionality,
      ),
      newUpgrade,
    );
  }
}

class LinearPriceGrowthFunctionality
    extends PriceGrowthFunctionality<LinearPriceGrowthFunctionality> {
  final int initialCakeTier;
  final Decimal initialPrice;
  final Decimal priceIncrement;
  final int levelsPerPriceIncrease;
  final Map<int, int> cakeTiersForLevels;

  const LinearPriceGrowthFunctionality({
    required this.initialCakeTier,
    required this.initialPrice,
    required this.priceIncrement,
    required this.levelsPerPriceIncrease,
    required this.cakeTiersForLevels,
  });

  @override
  (LinearPriceGrowthFunctionality, Upgrade<U>) executeFunctionality<
    U extends UpgradeFunctionality<U>
  >(Upgrade<U> upgrade, CakeBakerLogicController controller) {
    final newPrice =
        initialPrice +
        priceIncrement * (upgrade.level ~/ levelsPerPriceIncrease).toDecimal();
    final entriesSorted = cakeTiersForLevels.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    var newTier = initialCakeTier;

    for (final entry in entriesSorted) {
      if (upgrade.level < entry.key) {
        break;
      }

      newTier = entry.value;
    }

    return (this, upgrade.copyWith(price: newPrice, cakeTier: newTier));
  }
}
