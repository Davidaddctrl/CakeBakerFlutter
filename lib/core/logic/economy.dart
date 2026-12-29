import 'package:cake_baker/core/item/item.dart';
import 'package:decimal/decimal.dart';

class Economy {
  static (Decimal, Ingredient)? buyIngredient(
    Decimal money,
    Ingredient ingredient,
    int decimalScale,
  ) {
    if (money < ingredient.price) {
      return null;
    }

    Ingredient ingredientAfterPriceGrowth = applyIngredientPriceGrowth(
      ingredient,
      decimalScale,
    );

    Ingredient finalIngredient = applyCakeSalePriceAccountability(
      ingredient,
      ingredientAfterPriceGrowth,
      decimalScale,
    );

    return (money - ingredient.price, finalIngredient);
  }

  static Ingredient applyIngredientPriceGrowth(
    Ingredient ingredient,
    int decimalScale,
  ) {
    Decimal newTotal = ingredient.total + ingredient.increment;
    Decimal newAmount = ingredient.amount + ingredient.increment;
    Decimal fullIncreaseSlope = ingredient.increaseSlope + Decimal.fromInt(1);
    Decimal fastPriceIncrease = ingredient.fastPriceGrowthMultiplier != null
        ? newTotal * ingredient.fastPriceGrowthMultiplier!
        : Decimal.zero;

    return ingredient.copyWith(
      price: ((ingredient.price * fullIncreaseSlope) + fastPriceIncrease).round(
        scale: decimalScale,
      ),
      total: newTotal,
      amount: newAmount,
    );
  }

  static Ingredient applyCakeSalePriceAccountability(
    Ingredient oldIngredient,
    Ingredient newIngredient,
    int decimalScale,
  ) {
    List<int> tiersSorted = newIngredient.cakeSalePriceAccountability.keys
        .toList();
    tiersSorted.sort();
    int tiersAmount = newIngredient.cakeSalePriceAccountability.keys.length;
    Decimal denominator = (tiersAmount + 1).toDecimal();
    Map<int, Decimal> mutableAccountability = Map.of(
      newIngredient.cakeSalePriceAccountability,
    );

    Decimal priceDifference = newIngredient.price - oldIngredient.price;

    for (final tier in tiersSorted) {
      final factor = (Decimal.fromInt(tier) / denominator).toDecimal(
        scaleOnInfinitePrecision: decimalScale,
      );
      final oldAccountability = mutableAccountability[tier] ?? Decimal.zero;
      mutableAccountability[tier] =
          (oldAccountability + (factor * priceDifference)).round(
            scale: decimalScale,
          );
    }

    return newIngredient.copyWith(
      cakeSalePriceAccountability: Map.unmodifiableOf(mutableAccountability),
    );
  }

  static Decimal calculateFullCakePrice(
    Decimal baseCakeSalePrice,
    int cakeTier,
    List<Ingredient> ingredients,
  ) => baseCakeSalePrice +
        ingredients.fold<Decimal>(
          Decimal.zero,
          (total, ingredient) =>
              total +
              (ingredient.cakeSalePriceAccountability[cakeTier] ??
                  Decimal.zero),
        );
}
