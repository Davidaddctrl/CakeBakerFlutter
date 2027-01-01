import 'package:cake_baker/core/hook/int_double_map_hook.dart';
import 'package:cake_baker/core/hook/int_order_cake_config_map_hook.dart';
import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/order/cake_order.dart';
import 'package:cake_baker/core/order/order_cake_settings.dart';
import 'package:cake_baker/core/order/random_config.dart';
import 'package:cake_baker/core/oven_state.dart';
import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:dart_mappable/dart_mappable.dart' hide ItemCopyWith;
part 'save.mapper.dart';

@MappableClass()
class Save with SaveMappable {
  final List<Item> items;
  final int customerSatisfaction;
  final bool isFirstOrder;
  @MappableField(hook: IntDoubleMapHook())
  final Map<int, double> newOrderTimers;
  @MappableField(hook: IntOrderCakeConfigMapHook())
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
}
