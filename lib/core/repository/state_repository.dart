import 'package:cake_baker/core/repository/item_repository.dart';
import 'package:cake_baker/core/repository/order_repository.dart';
import 'package:cake_baker/core/repository/oven_repository.dart';
import 'package:cake_baker/core/repository/upgrade_repository.dart';

class StateRepository {
  final ItemRepository itemRepository = ItemRepository();
  late final OvenRepository ovenRepository = OvenRepository(
    ingredients: itemRepository.ingredients,
    items: itemRepository.items,
  );
  final OrderRepository orderRepository = OrderRepository();
  final UpgradeRepository upgradeRepository = UpgradeRepository();
  void dispose() {
    itemRepository.dispose();
    ovenRepository.dispose();
    orderRepository.dispose();
    upgradeRepository.dispose();
  }
}
