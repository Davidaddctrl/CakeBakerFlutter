import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/order/cake_order.dart';
import 'package:cake_baker/core/order/order_cake_settings.dart';
import 'package:cake_baker/core/order/random_config.dart';
import 'package:cake_baker/core/oven_state.dart';
import 'package:cake_baker/core/upgrade/upgrade.dart';

class Save {
  final List<Item> items;
  final int customerSatisfaction;
  final bool isFirstOrder;
  final Map<int, double> newOrderTimers;
  final Map<int, OrderCakeConfig> orderCakeConfigs;
  final List<CakeOrder> orders;
  final RandomConfig randomConfig;
  final OvenState ovenState;
  final List<Upgrade> upgrades;
  
  const Save({
    required this.items,
    required this.customerSatisfaction,
    required this.isFirstOrder,
    required this.newOrderTimers,
    required this.orderCakeConfigs,
    required this.orders,
    required this.randomConfig,
    required this.ovenState,
    required this.upgrades,
  });
  
  Save copyWith({
    List<Item>? items,
    int? customerSatisfaction,
    bool? isFirstOrder,
    Map<int, double>? newOrderTimers,
    Map<int, OrderCakeConfig>? orderCakeConfigs,
    List<CakeOrder>? orders,
    RandomConfig? randomConfig,
    OvenState? ovenState,
    List<Upgrade>? upgrades,
  }) {
    return Save(
      items: items ?? this.items,
      customerSatisfaction: customerSatisfaction ?? this.customerSatisfaction,
      isFirstOrder: isFirstOrder ?? this.isFirstOrder,
      newOrderTimers: newOrderTimers ?? this.newOrderTimers,
      orderCakeConfigs: orderCakeConfigs ?? this.orderCakeConfigs,
      orders: orders ?? this.orders,
      randomConfig: randomConfig ?? this.randomConfig,
      ovenState: ovenState ?? this.ovenState,
      upgrades: upgrades ?? this.upgrades,
    );
  } 
}
