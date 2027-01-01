import 'package:cake_baker/core/mapper/decimal_mapper.dart';
import 'package:decimal/decimal.dart';
import 'package:dart_mappable/dart_mappable.dart';
part 'cake_order.mapper.dart';

@MappableClass(includeCustomMappers: [DecimalMapper()])
class CakeOrder with CakeOrderMappable {
  final int cakeTier;
  final int amount;
  final Decimal salePrice;
  final double remainingTime;
  final double totalTime;
  final int id;
  
  const CakeOrder({
    required this.cakeTier,
    required this.amount,
    required this.salePrice,
    required this.remainingTime,
    required this.totalTime,
    required this.id,
  });
}
