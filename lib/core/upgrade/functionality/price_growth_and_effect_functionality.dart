part of "upgrade_functionality.dart";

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

  @override
  UpgradeStatistic calculateStatistic(
    Upgrade upgrade,
    CakeBakerLogicController controller,
  ) {
    return effect.calculateStatistic(upgrade, controller);
  }
}
