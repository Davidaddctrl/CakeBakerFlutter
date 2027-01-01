part of "upgrade_functionality.dart";

@MappableClass(includeCustomMappers: [DecimalMapper()])
class PriceGrowthAndEffectFunctionality<
  E extends UpgradeFunctionality,
  P extends UpgradeFunctionality
>
    extends UpgradeFunctionality
    with PriceGrowthAndEffectFunctionalityMappable<E, P> {
  final E effect;
  final P priceGrowth;

  const PriceGrowthAndEffectFunctionality({
    required this.effect,
    required this.priceGrowth,
  });

  @override
  (PriceGrowthAndEffectFunctionality<E, P>, Upgrade) executeFunctionality<
    U extends UpgradeFunctionality
  >(Upgrade upgrade, CakeBakerLogicController controller) {
    final (newEffectFunctionality, effectUpgrade) = effect.executeFunctionality(
      upgrade,
      controller,
    );
    final (newPriceGrowthFunctionality, newUpgrade) = priceGrowth
        .executeFunctionality(effectUpgrade, controller);

    return (
      PriceGrowthAndEffectFunctionality<E, P>(
        effect: newEffectFunctionality as E,
        priceGrowth: newPriceGrowthFunctionality as P,
      ),
      newUpgrade,
    );
  }

  @override
  UpgradeStatistic calculateStatistic(
    Upgrade upgrade,
    CakeBakerLogicController controller,
  ) {
    return effect.calculateStatistic(upgrade, controller);
  }
}
