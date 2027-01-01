part of "upgrade_functionality.dart";

@MappableClass(includeCustomMappers: [DecimalMapper()])
class LinearPriceGrowthFunctionality
    extends UpgradeFunctionality
    with LinearPriceGrowthFunctionalityMappable {
  final int initialCakeTier;
  final Decimal initialPrice;
  final Decimal priceIncrement;
  final int levelsPerPriceIncrease;
  @MappableField(hook: IntIntMapHook())
  final Map<int, int> cakeTiersForLevels;

  const LinearPriceGrowthFunctionality({
    required this.initialCakeTier,
    required this.initialPrice,
    required this.priceIncrement,
    required this.levelsPerPriceIncrease,
    required this.cakeTiersForLevels,
  });

  @override
  (LinearPriceGrowthFunctionality, Upgrade) executeFunctionality<
    U extends UpgradeFunctionality
  >(Upgrade upgrade, CakeBakerLogicController controller) {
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
