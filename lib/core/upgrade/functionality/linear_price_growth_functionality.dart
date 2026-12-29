part of "upgrade_functionality.dart";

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