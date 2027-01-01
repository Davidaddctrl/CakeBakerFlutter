part of "upgrade_functionality.dart";

@MappableClass(includeCustomMappers: [DecimalMapper()])
class CheaperIngredientFunctionality
    extends UpgradeFunctionality
    with CheaperIngredientFunctionalityMappable {
  static const int increaseSlopeDecimalScale = 6;

  final String ingredientId;
  final Decimal priceDivisor;
  final Decimal increaseSlopeDivisor;

  CheaperIngredientFunctionality({
    required this.ingredientId,
    required this.priceDivisor,
    required this.increaseSlopeDivisor,
  }) {
    if (priceDivisor <= Decimal.one) {
      throw ArgumentError.value(
        priceDivisor,
        "priceDivisor",
        "Must be greater than 1",
      );
    }
    if (increaseSlopeDivisor <= Decimal.one) {
      throw ArgumentError.value(
        increaseSlopeDivisor,
        "increaseSlopeDivisor",
        "Must be greater than 1",
      );
    }
  }

  static Decimal divideAndRound(Decimal value, Decimal divisor, int scale) {
    return (value / divisor)
        .toDecimal(scaleOnInfinitePrecision: scale + 4)
        .round(scale: scale);
  }

  Ingredient? _findIngredient(CakeBakerLogicController controller) {
    return controller.itemRepository
        .getItems()
        .whereType<Ingredient>()
        .firstWhereOrNull((ingredient) => ingredient.itemId == ingredientId);
  }

  @override
  (CheaperIngredientFunctionality, Upgrade) executeFunctionality<
    U extends UpgradeFunctionality
  >(Upgrade upgrade, CakeBakerLogicController controller) {
    final ingredient = _findIngredient(controller);
    if (ingredient == null) return (this, upgrade);

    controller.itemRepository.updateItem(
      ingredient.copyWith(
        price: divideAndRound(
          ingredient.price,
          priceDivisor,
          controller.decimalScale,
        ),
        increaseSlope: divideAndRound(
          ingredient.increaseSlope,
          increaseSlopeDivisor,
          increaseSlopeDecimalScale,
        ),
      ),
    );
    return (this, upgrade);
  }

  @override
  UpgradeStatistic calculateStatistic(
    Upgrade upgrade,
    CakeBakerLogicController controller,
  ) {
    final ingredient = _findIngredient(controller);
    if (ingredient == null) return NoStatistic();
    return PriceChangeStatistic(
      label: "${ingredient.name} Price",
      oldPrice: ingredient.price,
      newPrice: divideAndRound(
        ingredient.price,
        priceDivisor,
        controller.decimalScale,
      ),
    );
  }
}
