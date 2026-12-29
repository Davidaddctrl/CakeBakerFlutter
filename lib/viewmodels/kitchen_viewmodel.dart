
import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/order/cake_order.dart';
import 'package:cake_baker/core/oven_state.dart';
import 'package:cake_baker/utils/get_asset_image_size.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class KitchenViewmodel {
  final CakeBakerLogicController _controller;

  final ValueNotifier<Size?> _upgradeShopSize = ValueNotifier(null);
  late ValueListenable<Size?> upgradeShopSize = _upgradeShopSize;

  Future<void> _loadSize() async {
    final size = await getAssetImageSize('assets/images/upgrade_shop.png');
    _upgradeShopSize.value = size;
  }

  KitchenViewmodel(this._controller) {
    _loadSize();
  }

  ValueListenable<List<Item>> get items => _controller.itemRepository.items;
  ValueListenable<List<Ingredient>> get ingredients => _controller.itemRepository.ingredients;
  ValueListenable<Map<int, Cake>> get cakes => _controller.itemRepository.cakes;
  ValueListenable<OvenState> get ovenState => _controller.ovenRepository.ovenState;
  ValueListenable<bool> get canBake => _controller.ovenRepository.canBakeCurrentCake;
  ValueListenable<List<CakeOrder>> get orders => _controller.orderRepository.orders;
  ValueListenable<double?> get remainingTimeUntilNextOrder => _controller.orderRepository.remainingTimeUntilNextOrder;
  ValueListenable<int> get customerSatisfaction => _controller.orderRepository.customerSatisfaction;
  ValueListenable<Decimal> get currentCakeSalePrice => _controller.ovenRepository.currentCakeSalePrice;

  void bake() {
    _controller.bakeCake();
  }

  void setSelectedCake(int cakeTier) {
    _controller.setSelectedCake(cakeTier);
  }

  void fulfillOrder(CakeOrder order) {
    _controller.fulfillOrder(order);
  }
}