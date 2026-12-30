import 'package:cake_baker/core/order/cake_order.dart';
import 'package:cake_baker/core/order/order_cake_settings.dart';
import 'package:cake_baker/core/order/random_config.dart';
import 'package:cake_baker/core/save/save.dart';
import 'package:cake_baker/utils/derived_value_notifier.dart';
import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';

class OrderRepository {
  final ValueNotifier<int> customerSatisfaction = ValueNotifier(50);

  int getCustomerSatisfaction() => customerSatisfaction.value;
  void setCustomerSatisfaction(int satisfaction) =>
      customerSatisfaction.value = satisfaction;

  final ValueNotifier<Map<int, OrderCakeConfig>> orderCakeConfigs =
      ValueNotifier(Save.orderCakeConfigs);

  Map<int, OrderCakeConfig> getOrderCakeConfig() => orderCakeConfigs.value;
  OrderCakeConfig? getOrderCakeConfigByTier(int tier) =>
      orderCakeConfigs.value[tier];
  void setOrderCakeConfig(Map<int, OrderCakeConfig> orderCakeConfigs) =>
      this.orderCakeConfigs.value = orderCakeConfigs;
  void setOrderCakeConfigByTier(int tier, OrderCakeConfig orderCakeConfig) =>
      orderCakeConfigs.value = {
        ...orderCakeConfigs.value,
        tier: orderCakeConfig,
      };

  final ValueNotifier<List<CakeOrder>> orders = ValueNotifier([]);

  List<CakeOrder> getOrders() => orders.value;
  CakeOrder getOrderById(int id) =>
      orders.value.firstWhere((order) => order.id == id);
  void setOrders(List<CakeOrder> orders) => this.orders.value = orders;
  void addOrder(CakeOrder order) => setOrders(getOrders() + [order]);
  void updateOrder(CakeOrder order) => setOrders(
    orders.value
        .map((thisOrder) => thisOrder.id == order.id ? order : thisOrder)
        .toList(),
  );
  void removeOrderById(int id) =>
      setOrders(orders.value.where((order) => order.id != id).toList());

  final ValueNotifier<Map<int, double>> newOrderTimers = ValueNotifier({});
  late final DerivedValueNotifier<Map<int, double>, double?>
  remainingTimeUntilNextOrder = DerivedValueNotifier(newOrderTimers, (
    newOrderTimers,
  ) {
    return newOrderTimers.values.minOrNull;
  });

  Map<int, double> getNewOrderTimers() => newOrderTimers.value;
  double getNewOrderTimerByTiers(int tier) => newOrderTimers.value[tier] ?? 0;
  void setNewOrderTimers(Map<int, double> times) =>
      newOrderTimers.value = times;
  void addNewOrderTimer(int tier, double remainingTime) =>
      newOrderTimers.value = {...newOrderTimers.value, tier: remainingTime};
  void removeNewOrderTimer(int tier) =>
      newOrderTimers.value = Map.from(newOrderTimers.value)
        ..removeWhere((thisTier, _) => thisTier == tier);

  final ValueNotifier<bool> isFirstOrder = ValueNotifier(true);

  bool getIsFirstOrder() => isFirstOrder.value;
  void setIsFirstOrder(bool isFirstOrder) =>
      this.isFirstOrder.value = isFirstOrder;

  final ValueNotifier<RandomConfig> randomConfig = ValueNotifier(
    Save.randomConfig,
  );

  RandomConfig getRandomConfig() => randomConfig.value;
  void setRandomConfig(RandomConfig randomConfig) =>
      this.randomConfig.value = randomConfig;

  void dispose() {
    customerSatisfaction.dispose();
    orderCakeConfigs.dispose();
    orders.dispose();
    newOrderTimers.dispose();
  }
}
