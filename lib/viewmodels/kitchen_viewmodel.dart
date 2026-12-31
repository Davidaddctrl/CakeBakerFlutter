import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/order/cake_order.dart';
import 'package:cake_baker/core/oven_state.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';

class KitchenViewmodel {
  final CakeBakerLogicController _controller;

  KitchenViewmodel(this._controller);

  ValueListenable<List<Item>> get items => _controller.itemRepository.items;
  ValueListenable<List<Ingredient>> get ingredients =>
      _controller.itemRepository.ingredients;
  ValueListenable<Map<int, Cake>> get cakes => _controller.itemRepository.cakes;
  ValueListenable<OvenState> get ovenState =>
      _controller.ovenRepository.ovenState;
  ValueListenable<bool> get canBake =>
      _controller.ovenRepository.canBakeCurrentCake;
  ValueListenable<List<CakeOrder>> get orders =>
      _controller.orderRepository.orders;
  ValueListenable<double?> get remainingTimeUntilNextOrder =>
      _controller.orderRepository.remainingTimeUntilNextOrder;
  ValueListenable<int> get customerSatisfaction =>
      _controller.orderRepository.customerSatisfaction;
  ValueListenable<Decimal> get currentCakeSalePrice =>
      _controller.ovenRepository.currentCakeSalePrice;
  ValueListenable<Duration> get ovenBakeTime =>
      _controller.ovenRepository.bakeTime;
  ValueListenable<bool> get autoOvenEnabled =>
      _controller.ovenRepository.autoOvenEnabled;
  ValueListenable<bool> get autoOvenUnlocked =>
      _controller.ovenRepository.autoOvenUnlocked;

  void bake() {
    _controller.bakeCake();
  }

  void setSelectedCake(int cakeTier) {
    _controller.setSelectedCake(cakeTier);
  }

  void fulfillOrder(CakeOrder order) {
    _controller.fulfillOrder(order);
  }

  void setAutoOvenEnabled(bool enabled) {
    _controller.setAutoOvenEnabled(enabled);
  }
}
