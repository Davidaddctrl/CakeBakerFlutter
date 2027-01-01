import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/logic/order.dart';
import 'package:cake_baker/core/order/cake_order.dart';
import 'package:cake_baker/core/order/order_cake_settings.dart';
import 'package:cake_baker/core/order/random_config.dart';
import 'package:cake_baker/core/oven_state.dart';
import 'package:cake_baker/core/upgrade/functionality/upgrade_functionality.dart';
import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:decimal/decimal.dart';

class Save {
  // final List<Item> items;
  // final int customerSatisfaction;
  // final bool isFirstOrder;
  // final Map<int, double> newOrderTimers;
  // final Map<int, OrderCakeConfig> orderCakeConfigs;
  // final List<CakeOrder> orders;
  // final RandomConfig randomConfig;
  // final OvenState ovenState;
  // final List<Upgrade> upgrades;

  // static List<Item> defaultItems = [
  //   Ingredient(
  //     itemId: "butter",
  //     name: "Butter",
  //     imageId: "butter",
  //     useSmallImage: false,
  //     amount: Decimal.parse("0.4"),
  //     total: Decimal.zero,
  //     price: Decimal.parse("200"),
  //     fastPriceGrowthMultiplier: Decimal.one,
  //     increaseSlope: Decimal.parse("0.1"),
  //     increment: Decimal.one,
  //     cakeSalePriceAccountability: {
  //       1: Decimal.zero,
  //       2: Decimal.zero,
  //       3: Decimal.zero,
  //     },
  //     cakeRequirements: {
  //       1: Decimal.parse("0.2"),
  //       2: Decimal.parse("0.4"),
  //       3: Decimal.parse("0.8"),
  //     },
  //   ),
  //   Ingredient(
  //     itemId: "egg",
  //     name: "Egg",
  //     imageId: "egg",
  //     useSmallImage: false,
  //     amount: Decimal.parse("4"),
  //     total: Decimal.zero,
  //     price: Decimal.parse("75"),
  //     fastPriceGrowthMultiplier: null,
  //     increaseSlope: Decimal.parse("0.075"),
  //     increment: Decimal.one,
  //     cakeSalePriceAccountability: {
  //       1: Decimal.zero,
  //       2: Decimal.zero,
  //       3: Decimal.zero,
  //     },
  //     cakeRequirements: {
  //       1: Decimal.parse("4"),
  //       2: Decimal.parse("8"),
  //       3: Decimal.parse("12"),
  //     },
  //   ),
  //   Ingredient(
  //     itemId: "flour",
  //     name: "Flour",
  //     imageId: "flour",
  //     useSmallImage: false,
  //     amount: Decimal.parse("0.2"),
  //     total: Decimal.zero,
  //     price: Decimal.parse("375"),
  //     fastPriceGrowthMultiplier: Decimal.one,
  //     increaseSlope: Decimal.parse("0.2"),
  //     increment: Decimal.one,
  //     cakeSalePriceAccountability: {
  //       1: Decimal.zero,
  //       2: Decimal.zero,
  //       3: Decimal.zero,
  //     },
  //     cakeRequirements: {
  //       1: Decimal.parse("0.1"),
  //       2: Decimal.parse("0.2"),
  //       3: Decimal.parse("0.4"),
  //     },
  //   ),
  //   Ingredient(
  //     itemId: "sugar",
  //     name: "Sugar",
  //     imageId: "sugar",
  //     useSmallImage: false,
  //     amount: Decimal.parse("0.4"),
  //     total: Decimal.zero,
  //     price: Decimal.parse("200"),
  //     fastPriceGrowthMultiplier: Decimal.one,
  //     increaseSlope: Decimal.parse("0.1"),
  //     increment: Decimal.one,
  //     cakeSalePriceAccountability: {
  //       1: Decimal.zero,
  //       2: Decimal.zero,
  //       3: Decimal.zero,
  //     },
  //     cakeRequirements: {
  //       1: Decimal.parse("0.2"),
  //       2: Decimal.parse("0.4"),
  //       3: Decimal.parse("0.8"),
  //     },
  //   ),
  //   Ingredient(
  //     itemId: "vanilla_extract",
  //     name: "Vanilla Extract",
  //     imageId: "vanilla_extract",
  //     useSmallImage: false,
  //     amount: Decimal.parse("0.5"),
  //     total: Decimal.zero,
  //     price: Decimal.parse("125"),
  //     fastPriceGrowthMultiplier: Decimal.parse("0.5"),
  //     increaseSlope: Decimal.parse("0.15"),
  //     increment: Decimal.one,
  //     cakeSalePriceAccountability: {
  //       1: Decimal.zero,
  //       2: Decimal.zero,
  //       3: Decimal.zero,
  //     },
  //     cakeRequirements: {
  //       1: Decimal.parse("0.5"),
  //       2: Decimal.parse("1"),
  //       3: Decimal.parse("2"),
  //     },
  //   ),
  //   Ingredient(
  //     itemId: "baking_powder",
  //     name: "Baking Powder",
  //     imageId: "baking_powder",
  //     useSmallImage: false,
  //     amount: Decimal.parse("0.4"),
  //     total: Decimal.zero,
  //     price: Decimal.parse("200"),
  //     fastPriceGrowthMultiplier: Decimal.one,
  //     increaseSlope: Decimal.parse("0.1"),
  //     increment: Decimal.one,
  //     cakeSalePriceAccountability: {
  //       1: Decimal.zero,
  //       2: Decimal.zero,
  //       3: Decimal.zero,
  //     },
  //     cakeRequirements: {
  //       1: Decimal.parse("0.2"),
  //       2: Decimal.parse("0.4"),
  //       3: Decimal.parse("0.8"),
  //     },
  //   ),
  //   Ingredient(
  //     itemId: "cocoa_powder",
  //     name: "Cocoa Powder",
  //     imageId: "cocoa_powder",
  //     useSmallImage: false,
  //     amount: Decimal.parse("0"),
  //     total: Decimal.zero,
  //     price: Decimal.parse("5000"),
  //     fastPriceGrowthMultiplier: Decimal.one,
  //     increaseSlope: Decimal.parse("0.3"),
  //     increment: Decimal.one,
  //     cakeSalePriceAccountability: {
  //       1: Decimal.zero,
  //       2: Decimal.zero,
  //       3: Decimal.zero,
  //     },
  //     cakeRequirements: {
  //       1: Decimal.parse("0"),
  //       2: Decimal.parse("0.5"),
  //       3: Decimal.parse("0"),
  //     },
  //   ),
  //   Ingredient(
  //     itemId: "honey_pot",
  //     name: "Honey Pot",
  //     imageId: "honey_pot",
  //     useSmallImage: false,
  //     amount: Decimal.parse("0"),
  //     total: Decimal.zero,
  //     price: Decimal.parse("15000"),
  //     fastPriceGrowthMultiplier: Decimal.one,
  //     increaseSlope: Decimal.parse("1"),
  //     increment: Decimal.one,
  //     cakeSalePriceAccountability: {
  //       1: Decimal.zero,
  //       2: Decimal.zero,
  //       3: Decimal.zero,
  //     },
  //     cakeRequirements: {
  //       1: Decimal.parse("0"),
  //       2: Decimal.parse("0"),
  //       3: Decimal.parse("1"),
  //     },
  //   ),
  //   Cake(
  //     itemId: "vanilla_cake",
  //     name: "Vanilla Cake",
  //     imageId: "vanilla_cake",
  //     useSmallImage: false,
  //     amount: Decimal.zero,
  //     tier: 1,
  //     baseSalePrice: Decimal.parse("1350"),
  //   ),
  //   Cake(
  //     itemId: "chocolate_cake",
  //     name: "Chocolate Cake",
  //     imageId: "chocolate_cake",
  //     useSmallImage: false,
  //     amount: Decimal.zero,
  //     tier: 2,
  //     baseSalePrice: Decimal.parse("6000"),
  //   ),
  //   Cake(
  //     itemId: "honey_cake",
  //     name: "Honey Cake",
  //     imageId: "honey_cake",
  //     useSmallImage: false,
  //     amount: Decimal.zero,
  //     tier: 3,
  //     baseSalePrice: Decimal.parse("6500"),
  //   ),
  //   Money(
  //     itemId: "money",
  //     name: "Money",
  //     imageId: "money",
  //     useSmallImage: true,
  //     amount: Decimal.zero,
  //   ),
  // ];
  //
  // static Map<int, OrderCakeConfig> orderCakeConfigs = {
  //   1: OrderCakeConfig(
  //     allocatedTimeMax: 20,
  //     allocatedTimeMin: 15,
  //     saleMaxChange: 1.01,
  //     saleMinChange: 0.99,
  //     maxAmount: 5,
  //     waitTimeMax: 16,
  //     waitTimeMin: 12,
  //     maxFulfilledCustomerSatisfaction: 7,
  //     minFulfilledCustomerSatisfaction: 3,
  //     maxUnfulfilledCustomerSatisfaction: -4,
  //     minUnfulfilledCustomerSatisfaction: -12,
  //   ),
  //   2: OrderCakeConfig(
  //     allocatedTimeMax: 25,
  //     allocatedTimeMin: 15,
  //     saleMaxChange: 1.25,
  //     saleMinChange: 0.95,
  //     maxAmount: 3,
  //     waitTimeMax: 20,
  //     waitTimeMin: 15,
  //     maxFulfilledCustomerSatisfaction: 15,
  //     minFulfilledCustomerSatisfaction: 8,
  //     maxUnfulfilledCustomerSatisfaction: -7,
  //     minUnfulfilledCustomerSatisfaction: -20,
  //   ),
  //   3: OrderCakeConfig(
  //     allocatedTimeMax: 35,
  //     allocatedTimeMin: 25,
  //     saleMaxChange: 1.35,
  //     saleMinChange: 0.91,
  //     maxAmount: 2,
  //     waitTimeMax: 30,
  //     waitTimeMin: 20,
  //     maxFulfilledCustomerSatisfaction: 20,
  //     minFulfilledCustomerSatisfaction: 15,
  //     maxUnfulfilledCustomerSatisfaction: -14,
  //     minUnfulfilledCustomerSatisfaction: -26,
  //   ),
  // };
  //
  // static List<Upgrade> upgrades = [
  //   Upgrade<PriceGrowthAndEffectFunctionality>(
  //     upgradeId: "faster_oven",
  //     pageId: "Oven",
  //     name: "Faster Oven",
  //     imageId: "oven",
  //     price: Decimal.one,
  //     cakeTier: 1,
  //     level: 0,
  //     maxLevel: 45,
  //     functionality:
  //         PriceGrowthAndEffectFunctionality<
  //           FasterOvenFunctionality,
  //           LinearPriceGrowthFunctionality
  //         >(
  //           effect: FasterOvenFunctionality(),
  //           priceGrowth: LinearPriceGrowthFunctionality(
  //             initialCakeTier: 1,
  //             initialPrice: Decimal.one,
  //             priceIncrement: Decimal.one,
  //             levelsPerPriceIncrease: 20,
  //             cakeTiersForLevels: {30: 2, 40: 3},
  //           ),
  //         ),
  //   ),
  //   Upgrade<AutoOvenFunctionality>(
  //     upgradeId: "auto_oven",
  //     pageId: "Oven",
  //     name: "Auto Oven",
  //     imageId: "oven",
  //     price: Decimal.fromInt(3),RandomConfig randomConfig = RandomConfig(
  //   minWeight: 0.1,
  //   maxWeight: 2,
  //   weightBias: -1.5,
  // );
  //     cakeTier: 1,
  //     level: 0,
  //     maxLevel: 1,
  //     functionality: AutoOvenFunctionality(enabled: false),
  //   ),
  //   Upgrade<PriceGrowthAndEffectFunctionality>(
  //     upgradeId: "cheaper_egg",
  //     pageId: "Egg",
  //     name: "Cheaper Egg",
  //     imageId: "egg",
  //     price: Decimal.fromInt(1),
  //     cakeTier: 1,
  //     level: 0,
  //     maxLevel: null,
  //     functionality:
  //     PriceGrowthAndEffectFunctionality<
  //         CheaperIngredientFunctionality,
  //         LinearPriceGrowthFunctionality
  //     >(
  //       effect: CheaperIngredientFunctionality(
  //         ingredientId: "egg",
  //         priceDivisor: Decimal.parse("2"),
  //         increaseSlopeDivisor: Decimal.parse("1.75")
  //       ),
  //       priceGrowth: LinearPriceGrowthFunctionality(
  //         initialCakeTier: 1,
  //         initialPrice: Decimal.fromInt(1),
  //         priceIncrement: Decimal.fromInt(1),
  //         levelsPerPriceIncrease: 2,
  //         cakeTiersForLevels: {10: 2},
  //       ),
  //     ),
  //   ),
  //   Upgrade<PriceGrowthAndEffectFunctionality>(
  //     upgradeId: "dense_egg",
  //     pageId: "Egg",
  //     name: "Dense Egg",
  //     imageId: "egg",
  //     price: Decimal.fromInt(3),
  //     cakeTier: 1,
  //     level: 0,
  //     maxLevel: 23,
  //     functionality:
  //     PriceGrowthAndEffectFunctionality<
  //         DenseIngredientFunctionality,
  //         LinearPriceGrowthFunctionality
  //     >(
  //       effect: DenseIngredientFunctionality(
  //         ingredientId: "egg",
  //         requirementDecrementPerCakeTier: {
  //           1: {0: Decimal.parse("0.5"), 8: Decimal.zero},
  //           2: {0: Decimal.parse("0.5"), 16: Decimal.zero},
  //           3: {0: Decimal.parse("0.5"), 24: Decimal.zero},
  //         },
  //       ),
  //       priceGrowth: LinearPriceGrowthFunctionality(
  //         initialCakeTier: 1,
  //         initialPrice: Decimal.fromInt(3),
  //         priceIncrement: Decimal.fromInt(2),
  //         levelsPerPriceIncrease: 12,
  //         cakeTiersForLevels: {15: 2},
  //       ),
  //     ),
  //   ),
  // ];
  //
  // static RandomConfig randomConfig = RandomConfig(
  //   minWeight: 0.1,
  //   maxWeight: 2,
  //   weightBias: -1.5,
  // );
}
