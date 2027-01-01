import 'package:dart_mappable/dart_mappable.dart';
part 'order_cake_settings.mapper.dart';

@MappableClass()
class OrderCakeConfig with OrderCakeConfigMappable {
  final double allocatedTimeMax;
  final double allocatedTimeMin;
  final double saleMaxChange;
  final double saleMinChange;
  final int maxAmount;
  final double waitTimeMax;
  final double waitTimeMin;
  final int maxFulfilledCustomerSatisfaction;
  final int minFulfilledCustomerSatisfaction;
  final int maxUnfulfilledCustomerSatisfaction;
  final int minUnfulfilledCustomerSatisfaction;

  const OrderCakeConfig({
    required this.allocatedTimeMax,
    required this.allocatedTimeMin,
    required this.saleMaxChange,
    required this.saleMinChange,
    required this.maxAmount,
    required this.waitTimeMax,
    required this.waitTimeMin,
    required this.maxFulfilledCustomerSatisfaction,
    required this.minFulfilledCustomerSatisfaction,
    required this.maxUnfulfilledCustomerSatisfaction,
    required this.minUnfulfilledCustomerSatisfaction,
  });
}
