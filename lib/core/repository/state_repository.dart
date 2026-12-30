import 'package:cake_baker/core/repository/item_repository.dart';
import 'package:cake_baker/core/repository/order_repository.dart';
import 'package:cake_baker/core/repository/oven_repository.dart';
import 'package:cake_baker/core/repository/upgrade_repository.dart';

class StateRepository {
  final ItemRepository itemRepository = ItemRepository();
  final UpgradeRepository upgradeRepository = UpgradeRepository();
  late final OvenRepository ovenRepository = OvenRepository(
    ingredients: itemRepository.ingredients,
    items: itemRepository.items,
    upgrades: upgradeRepository.upgrades
  );
  final OrderRepository orderRepository = OrderRepository();
  void dispose() {
    itemRepository.dispose();
    ovenRepository.dispose();
    orderRepository.dispose();
    upgradeRepository.dispose();
  }
}
