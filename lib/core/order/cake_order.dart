import 'package:decimal/decimal.dart';

class CakeOrder {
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
  
  CakeOrder copyWith({
    int? cakeTier,
    int? amount,
    Decimal? salePrice,
    double? remainingTime,
    double? totalTime,
    int? id,
  }) {
    return CakeOrder(
      cakeTier: cakeTier ?? this.cakeTier,
      amount: amount ?? this.amount,
      salePrice: salePrice ?? this.salePrice,
      remainingTime: remainingTime ?? this.remainingTime,
      totalTime: totalTime ?? this.totalTime,
      id: id ?? this.id,
    );
  }

  @override
  String toString() {
    return 'CakeOrder{cakeTier: $cakeTier, amount: $amount, salePrice: $salePrice, remainingTime: $remainingTime, totalTime: $totalTime, id: $id}';
  }
}
