import 'package:decimal/decimal.dart';

sealed class Item {
  final String itemId;
  final String name; //TODO: Eventually replace this with nameId
  final String imageId;
  final bool useSmallImage;
  final Decimal amount;

  const Item({
    required this.itemId,
    required this.name,
    required this.imageId,
    required this.useSmallImage,
    required this.amount,
  });
}

final class Ingredient extends Item {
  final Decimal total;
  final Decimal price;
  final Decimal? fastPriceGrowthMultiplier;
  final Decimal increaseSlope;
  final Decimal increment;
  final Map<int, Decimal> cakeSalePriceAccountability;
  final Map<int, Decimal> cakeRequirements;

  static const _undefined = Object();

  const Ingredient({
    required super.itemId,
    required super.name,
    required super.imageId,
    required super.useSmallImage,
    required super.amount,
    required this.total,
    required this.price,
    required this.fastPriceGrowthMultiplier,
    required this.increaseSlope,
    required this.increment,
    required this.cakeSalePriceAccountability,
    required this.cakeRequirements,
  });

  Ingredient copyWith({
    String? itemId,
    String? name,
    String? imageId,
    bool? useSmallImage,
    Decimal? amount,
    Decimal? total,
    Decimal? price,
    Object? fastPriceGrowthMultiplier = _undefined,
    Decimal? increaseSlope,
    Decimal? increment,
    Map<int, Decimal>? cakeSalePriceAccountability,
    Map<int, Decimal>? cakeRequirements,
  }) {
    return Ingredient(
      itemId: itemId ?? this.itemId,
      name: name ?? this.name,
      imageId: imageId ?? this.imageId,
      useSmallImage: useSmallImage ?? this.useSmallImage,
      amount: amount ?? this.amount,
      total: total ?? this.total,
      price: price ?? this.price,
      fastPriceGrowthMultiplier:
          identical(fastPriceGrowthMultiplier, _undefined)
          ? this.fastPriceGrowthMultiplier
          : fastPriceGrowthMultiplier as Decimal?,
      increaseSlope: increaseSlope ?? this.increaseSlope,
      increment: increment ?? this.increment,
      cakeSalePriceAccountability:
          cakeSalePriceAccountability ?? this.cakeSalePriceAccountability,
      cakeRequirements: cakeRequirements ?? this.cakeRequirements,
    );
  }
}

final class Cake extends Item {
  final int tier;
  final Decimal baseSalePrice;

  const Cake({
    required super.itemId,
    required super.name,
    required super.imageId,
    required super.useSmallImage,
    required super.amount,
    required this.tier,
    required this.baseSalePrice,
  });

  Cake copyWith({
    String? itemId,
    String? name,
    String? imageId,
    bool? useSmallImage,
    Decimal? amount,
    int? tier,
    Decimal? baseSalePrice,
  }) {
    return Cake(
      itemId: itemId ?? this.itemId,
      name: name ?? this.name,
      imageId: imageId ?? this.imageId,
      useSmallImage: useSmallImage ?? this.useSmallImage,
      amount: amount ?? this.amount,
      tier: tier ?? this.tier,
      baseSalePrice: baseSalePrice ?? this.baseSalePrice,
    );
  }
}

final class Money extends Item {
  const Money({
    required super.itemId,
    required super.name,
    required super.imageId,
    required super.useSmallImage,
    required super.amount,
  });

  Money copyWith({
    String? itemId,
    String? name,
    String? imageId,
    bool? useSmallImage,
    Decimal? amount,
  }) {
    return Money(
      itemId: itemId ?? this.itemId,
      name: name ?? this.name,
      imageId: imageId ?? this.imageId,
      useSmallImage: useSmallImage ?? this.useSmallImage,
      amount: amount ?? this.amount,
    );
  }
}
