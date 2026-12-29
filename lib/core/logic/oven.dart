import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/oven_state.dart';
import 'package:cake_baker/utils/in_seconds_double.dart';
import 'package:decimal/decimal.dart';

class Oven {
  static (OvenState, int?) tickOven(
    OvenState ovenState,
    Duration ovenTickRate,
    Duration bakeTime,
  ) {
    if (ovenState.currentlyBakingCake != null) {
      final increment = ovenTickRate.inSecondsExact.toDouble() / bakeTime.inSecondsExact.toDouble();
      final updateProgressOvenState = ovenState.copyWith(
        ovenProgress:
            ovenState.ovenProgress +
            increment,
      );
      if ((ovenState.ovenProgress + increment) >= 1) {
        return (updateProgressOvenState.copyWith(
          currentlyBakingCake: null,
          ovenProgress: 0,
        ), updateProgressOvenState.currentlyBakingCake);
      } else {
        return (updateProgressOvenState, null);
      }
    }
    return (ovenState, null);
  }

  static bool canBake(int cakeTier, List<Ingredient> ingredients) {
    for (final ingredient in ingredients) {
      if ((ingredient.cakeRequirements[cakeTier] ?? Decimal.zero) >
          ingredient.amount) {
        return false;
      }
    }
    return true;
  }

  static List<Ingredient>? subtractCakeRequirements(
    int cakeTier,
    List<Ingredient> ingredients,
  ) {
    if (!canBake(cakeTier, ingredients)) {
      return null;
    }
    return ingredients.map((ingredient) {
      return ingredient.copyWith(
        amount: ingredient.amount - (ingredient.cakeRequirements[cakeTier] ?? Decimal.zero)
      );
    }).toList();
  }
}
