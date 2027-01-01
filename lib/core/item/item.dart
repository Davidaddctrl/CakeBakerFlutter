import 'package:cake_baker/core/hook/int_decimal_map_hook.dart';
import 'package:cake_baker/core/mapper/decimal_mapper.dart';
import 'package:decimal/decimal.dart';
import 'package:dart_mappable/dart_mappable.dart';
part 'item.mapper.dart';

@MappableClass(includeCustomMappers: [DecimalMapper()], discriminatorKey: "type")
sealed class Item with ItemMappable {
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

@MappableClass(includeCustomMappers: [DecimalMapper()], discriminatorValue: "ingredient")
final class Ingredient extends Item with IngredientMappable {
  final Decimal total;
  final Decimal price;
  final Decimal fastPriceGrowthMultiplier;
  final Decimal increaseSlope;
  final Decimal increment;
  @MappableField(hook: IntDecimalMapHook())
  final Map<int, Decimal> cakeSalePriceAccountability;
  @MappableField(hook: IntDecimalMapHook())
  final Map<int, Decimal> cakeRequirements;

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
}


@MappableClass(includeCustomMappers: [DecimalMapper()], discriminatorValue: "cake")
final class Cake extends Item with CakeMappable {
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
}


@MappableClass(includeCustomMappers: [DecimalMapper()], discriminatorValue: "money")
final class Money extends Item with MoneyMappable {
  const Money({
    required super.itemId,
    required super.name,
    required super.imageId,
    required super.useSmallImage,
    required super.amount,
  });
}
