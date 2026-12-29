class OrderCakeConfig {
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
  
  OrderCakeConfig copyWith({
    double? allocatedTimeMax,
    double? allocatedTimeMin,
    double? saleMaxChange,
    double? saleMinChange,
    int? maxAmount,
    double? waitTimeMax,
    double? waitTimeMin,
    int? maxFulfilledCustomerSatisfaction,
    int? minFulfilledCustomerSatisfaction,
    int? maxUnfulfilledCustomerSatisfaction,
    int? minUnfulfilledCustomerSatisfaction,
  }) {
    return OrderCakeConfig(
      allocatedTimeMax: allocatedTimeMax ?? this.allocatedTimeMax,
      allocatedTimeMin: allocatedTimeMin ?? this.allocatedTimeMin,
      saleMaxChange: saleMaxChange ?? this.saleMaxChange,
      saleMinChange: saleMinChange ?? this.saleMinChange,
      maxAmount: maxAmount ?? this.maxAmount,
      waitTimeMax: waitTimeMax ?? this.waitTimeMax,
      waitTimeMin: waitTimeMin ?? this.waitTimeMin,
      maxFulfilledCustomerSatisfaction:
          maxFulfilledCustomerSatisfaction ??
          this.maxFulfilledCustomerSatisfaction,
      minFulfilledCustomerSatisfaction:
          minFulfilledCustomerSatisfaction ??
          this.minFulfilledCustomerSatisfaction,
      maxUnfulfilledCustomerSatisfaction:
          maxUnfulfilledCustomerSatisfaction ??
          this.maxUnfulfilledCustomerSatisfaction,
      minUnfulfilledCustomerSatisfaction:
          minUnfulfilledCustomerSatisfaction ??
          this.minUnfulfilledCustomerSatisfaction,
    );
  } 
}
