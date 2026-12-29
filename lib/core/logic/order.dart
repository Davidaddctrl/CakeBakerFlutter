import 'dart:math' as math;
import 'package:cake_baker/core/order/cake_order.dart';
import 'package:cake_baker/core/order/order_cake_settings.dart';
import 'package:cake_baker/core/order/random_config.dart';
import 'package:cake_baker/utils/in_seconds_double.dart';
import 'package:cake_baker/utils/math.dart';
import 'package:decimal/decimal.dart';
import 'package:cake_baker/utils/comparable_min_max.dart';

class Order {
  static int? selectCakeTier(
    List<int> availableCakeTiers,
    int customerSatisfaction,
    RandomConfig randomConfig,
    math.Random random,
  ) {
    if (availableCakeTiers.isEmpty) return null;
    final weight = mapDoubleBiased(
      customerSatisfaction.toDouble(),
      1,
      100,
      randomConfig.minWeight,
      randomConfig.maxWeight,
      randomConfig.weightBias,
    );
    final cakeTier = weightedRandomItem(weight, availableCakeTiers, random);
    return cakeTier;
  }

  static CakeOrder createOrder(
    int cakeTier,
    Decimal cakeAmount,
    Decimal baseCakePrice,
    int customerSatisfaction,
    OrderCakeConfig orderCakeConfig,
    int decimalScale,
    RandomConfig randomConfig,
    math.Random random,
  ) {
    final weight = mapDoubleBiased(
      customerSatisfaction.toDouble(),
      1,
      100,
      randomConfig.minWeight,
      randomConfig.maxWeight,
      randomConfig.weightBias,
    );
    final cakeOrderAmount = min(
      max(cakeAmount, Decimal.one),
      weightedRandomInt(weight, orderCakeConfig.maxAmount, random).toDecimal() +
          Decimal.one,
    ).toDouble().toInt();
    final cakePriceModifier = mapDouble(
      weightedRandom(weight, 1.0, random),
      0,
      1,
      orderCakeConfig.saleMinChange,
      orderCakeConfig.saleMaxChange,
    );
    final cakePrice =
        (baseCakePrice *
                Decimal.parse(cakePriceModifier.toString()) *
                Decimal.fromInt(cakeOrderAmount))
            .round(scale: decimalScale);
    final allocatedTime =
        mapDouble(
          weightedRandom(weight, 1.0, random),
          0,
          1,
          orderCakeConfig.allocatedTimeMin,
          orderCakeConfig.allocatedTimeMax,
        ) *
        cakeOrderAmount.toDouble();
    return CakeOrder(
      cakeTier: cakeTier,
      amount: cakeOrderAmount,
      salePrice: cakePrice,
      remainingTime: allocatedTime,
      totalTime: allocatedTime,
      id: 10000 + random.nextInt(99999 - 10000 + 1),
    );
  }

  static double calculateWaitTime(
    int customerSatisfaction,
    OrderCakeConfig orderCakeConfig,
    bool isFirstBake,
    RandomConfig randomConfig,
    math.Random random,
  ) {
    final weight = mapDoubleBiased(
      customerSatisfaction.toDouble(),
      1,
      100,
      randomConfig.minWeight,
      randomConfig.maxWeight,
      randomConfig.weightBias,
    );
    final waitTime = isFirstBake
        ? 0.0
        : mapDouble(
            weightedRandomInt(weight, 10001, random).toDouble(),
            0.0,
            10000.0,
            orderCakeConfig.waitTimeMax,
            orderCakeConfig.waitTimeMin,
          );
    return waitTime;
  }

  static TickOrderCreateResult tickOrderCreate(
    double currentTimer,
    int cakeTier,
    Decimal cakeAmount,
    Decimal baseCakePrice,
    int customerSatisfaction,
    OrderCakeConfig orderCakeConfig,
    int decimalScale,
    Duration orderTickRate,
    RandomConfig randomConfig,
    math.Random random,
  ) {
    final timerAfterTick = currentTimer - orderTickRate.inSecondsExact;
    if (timerAfterTick > 0) {
      return TimerResult(timerAfterTick);
    }
    final order = createOrder(
      cakeTier,
      cakeAmount,
      baseCakePrice,
      customerSatisfaction,
      orderCakeConfig,
      decimalScale,
      randomConfig,
      random,
    );
    return CakeOrderResult(order);
  }

  static (CakeOrder, bool) updateOrder(
    CakeOrder order,
    Duration orderTickRate,
  ) {
    final newOrder = order.copyWith(
      remainingTime: order.remainingTime - orderTickRate.inSecondsExact,
    );
    if (newOrder.remainingTime > 0) {
      return (newOrder, false);
    } else {
      return (newOrder, true);
    }
  }

  static int calculateFailedOrderCustomerSatisfaction(
      CakeOrder order,
      int customerSatisfaction,
      OrderCakeConfig orderCakeConfig,
      RandomConfig randomConfig,
      math.Random random,
      ) {
    final weight = mapDoubleBiased(
      customerSatisfaction.toDouble(),
      1,
      100,
      randomConfig.minWeight,
      randomConfig.maxWeight,
      randomConfig.weightBias,
    );
    final modifier = mapDouble(
        weightedRandomInt(weight, 10001, random).toDouble(),
        0,
        10000,
        orderCakeConfig.maxUnfulfilledCustomerSatisfaction.toDouble(),
        orderCakeConfig.minUnfulfilledCustomerSatisfaction.toDouble()
    ).toInt();

    return math.max(1, customerSatisfaction + modifier);
  }

  static int calculateFulfilledOrderCustomerSatisfaction(
      CakeOrder order,
      int customerSatisfaction,
      OrderCakeConfig orderCakeConfig,
      RandomConfig randomConfig,
      math.Random random,
      ) {
    final weight = mapDoubleBiased(
      order.remainingTime / order.totalTime,
      0,
      1,
      randomConfig.minWeight,
      randomConfig.maxWeight,
      randomConfig.weightBias,
    );
    final modifier = (mapDouble(
        weightedRandomInt(weight, 10001, random).toDouble(),
        0,
        10000,
        orderCakeConfig.minFulfilledCustomerSatisfaction.toDouble(),
        orderCakeConfig.maxFulfilledCustomerSatisfaction.toDouble()
    ) * order.amount).toInt();

    return math.min(100, customerSatisfaction + modifier);
  }
}

sealed class TickOrderCreateResult {
  const TickOrderCreateResult();
}

final class TimerResult extends TickOrderCreateResult {
  final double value;
  const TimerResult(this.value);
}

final class CakeOrderResult extends TickOrderCreateResult {
  final CakeOrder value;
  const CakeOrderResult(this.value);
}
