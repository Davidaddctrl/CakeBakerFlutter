part of "upgrade_functionality.dart";

@MappableClass(includeCustomMappers: [DecimalMapper()])
class DenseIngredientFunctionality
    extends UpgradeFunctionality
    with DenseIngredientFunctionalityMappable {
  final String ingredientId;
  @MappableField(hook: IntIntDecimalMapHook())
  final Map<int, Map<int, Decimal>> requirementDecrementPerCakeTier;

  DenseIngredientFunctionality({
    required this.ingredientId,
    required this.requirementDecrementPerCakeTier,
  });

  static Map<int, Decimal> calculateNewRequirements(
    Map<int, Decimal> cakeRequirements,
    Map<int, Map<int, Decimal>> requirementDecrementPerCakeTier,
    int level,
  ) => cakeRequirements.map((tier, requirement) {
    final decrementMapForLevel = requirementDecrementPerCakeTier[tier];
    if (decrementMapForLevel == null) return MapEntry(tier, requirement);

    final entriesSorted = decrementMapForLevel.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    var decrement = Decimal.zero;

    for (final entry in entriesSorted) {
      if (level < entry.key) {
        break;
      }

      decrement = entry.value;
    }

    return MapEntry(tier, requirement - decrement);
  });

  @override
  (DenseIngredientFunctionality, Upgrade) executeFunctionality<
    U extends UpgradeFunctionality
  >(Upgrade upgrade, CakeBakerLogicController controller) {
    final ingredient = controller.itemRepository
        .getItems()
        .whereType<Ingredient>()
        .firstWhereOrNull((ingredient) => ingredient.itemId == ingredientId);
    if (ingredient == null) return (this, upgrade);
    controller.itemRepository.updateItem(
      ingredient.copyWith(
        cakeRequirements: ingredient.cakeRequirements.map((tier, requirement) {
          final decrementMapForLevel = requirementDecrementPerCakeTier[tier];
          if (decrementMapForLevel == null) return MapEntry(tier, requirement);

          final entriesSorted = decrementMapForLevel.entries.toList()
            ..sort((a, b) => a.key.compareTo(b.key));
          var decrement = Decimal.zero;

          for (final entry in entriesSorted) {
            if (upgrade.level < entry.key) {
              break;
            }

            decrement = entry.value;
          }

          return MapEntry(tier, requirement - decrement);
        }),
      ),
    );
    return (this, upgrade);
  }

  @override
  UpgradeStatistic calculateStatistic(
    Upgrade upgrade,
    CakeBakerLogicController controller,
  ) {
    final ingredient = controller.itemRepository
        .getItems()
        .whereType<Ingredient>()
        .firstWhereOrNull((ingredient) => ingredient.itemId == ingredientId);
    if (ingredient == null) return NoStatistic();
    final oldRequirements = ingredient.cakeRequirements;
    final newRequirements = calculateNewRequirements(
      oldRequirements,
      requirementDecrementPerCakeTier,
      upgrade.level + 1,
    );
    if (mapEquals(oldRequirements, newRequirements)) return NoStatistic();
    final cakes = controller.itemRepository.getItems().whereType<Cake>();
    for (final oldEntry in oldRequirements.entries.sortedBy(
      (entry) => entry.key,
    )) {
      final tier = oldEntry.key;
      final cake = cakes.firstWhereOrNull((cake) => cake.tier == tier);
      if (cake == null) continue;
      final oldRequirement = oldEntry.value;
      final newRequirement = newRequirements[tier] ?? oldRequirement;
      if (oldRequirement != newRequirement) {
        return DecimalChangeStatistic(
          label: "${cake.name} Requirement",
          oldDecimal: oldRequirement,
          newDecimal: newRequirement,
        );
      }
    }
    return NoStatistic();
  }
}
