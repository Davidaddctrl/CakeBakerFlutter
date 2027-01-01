import 'dart:async';
import 'dart:math';

import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/logic/economy.dart';
import 'package:cake_baker/core/logic/order.dart';
import 'package:cake_baker/core/logic/oven.dart';
import 'package:cake_baker/core/order/cake_order.dart';
import 'package:cake_baker/core/oven_state.dart';
import 'package:cake_baker/core/repository/state_repository.dart';
import 'package:cake_baker/core/save/save.dart';
import 'package:cake_baker/core/save/saves.dart';
import 'package:cake_baker/core/upgrade/functionality/upgrade_functionality.dart';
import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:cake_baker/ui/screens/manager/screen_manager.dart';
import 'package:collection/collection.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

class CakeBakerLogicController {
  final ScreenManager screens;
  final StateRepository repository;
  final int decimalScale;
  Timer? _timer;
  late final AppLifecycleListener _lifecycleListener;
  late final itemRepository = repository.itemRepository;
  late final ovenRepository = repository.ovenRepository;
  late final orderRepository = repository.orderRepository;
  late final upgradeRepository = repository.upgradeRepository;
  final Stopwatch stopwatch = Stopwatch();

  Random random = Random();

  static const Duration tickRate = Duration(milliseconds: 100);

  bool get isRunning => _timer != null;

  CakeBakerLogicController(this.repository, this.screens, this.decimalScale) {
    loadSave(Saves.defaultSave);

    _lifecycleListener = AppLifecycleListener(
      onStateChange: (state) {
        if (state == AppLifecycleState.resumed) {
          start();
        } else {
          stop();
        }
      },
    );

    if (WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) {
      start();
    }
  }

  void start() {
    if (_timer != null) return;

    stopwatch
      ..reset()
      ..start();

    _timer = Timer.periodic(tickRate, (_) {
      final dt = stopwatch.elapsedMicroseconds / 1000000.0;

      stopwatch.reset();

      update(dt);
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  void update(double dt) {
    tickOven();
    tickAutoOven();
    tickOrderCreationTimers();
    tickOrderCreate();
    tickOrderCreationTimers();
    tickOrderTimer();
  }

  void tickOven() {
    OvenState ovenState = ovenRepository.getOvenState();
    final (newOvenState, newCakeTier) = Oven.tickOven(
      ovenState,
      tickRate,
      ovenRepository.getBakeTime(),
    );
    ovenRepository.updateOvenState(newOvenState);
    final Cake? cake = itemRepository
        .getItems()
        .whereType<Cake>()
        .firstWhereOrNull((cake) {
          return cake.tier == newCakeTier;
        });
    if (cake != null) {
      itemRepository.updateItem(
        cake.copyWith(amount: cake.amount + Decimal.one),
      );
    }
  }

  void tickAutoOven() {
    if (ovenRepository.getOvenState().currentlyBakingCake != null) return;
    final result = Oven.getAutoOven(upgradeRepository.getUpgrades());
    if (result == null) return;
    final (autoOven, functionality) = result;
    if (autoOven.level != 1 || !functionality.enabled) return;

    bakeCake();
  }

  void tickOrderCreationTimers() {
    final newOrderTimers = orderRepository.getNewOrderTimers();
    final customerSatisfaction = orderRepository.getCustomerSatisfaction();
    final cakeTier = Order.selectCakeTier(
      itemRepository
          .getItems()
          .whereType<Cake>()
          .where((cake) => cake.amount > Decimal.zero)
          .map((cake) => cake.tier)
          .where((tier) => !newOrderTimers.containsKey(tier))
          .sorted((a, b) => a.compareTo(b))
          .toList(),
      customerSatisfaction,
      orderRepository.getRandomConfig(),
      random,
    );
    if (cakeTier == null) return;

    final orderCakeConfig = orderRepository.getOrderCakeConfigByTier(cakeTier);
    if (orderCakeConfig == null) return;

    final waitTime = Order.calculateWaitTime(
      customerSatisfaction,
      orderCakeConfig,
      orderRepository.getIsFirstOrder(),
      orderRepository.getRandomConfig(),
      random,
    );

    orderRepository.setIsFirstOrder(false);

    orderRepository.addNewOrderTimer(cakeTier, waitTime);
  }

  void tickOrderCreate() {
    final newTimers = <int, double>{};

    for (final entry in orderRepository.getNewOrderTimers().entries) {
      final tier = entry.key;
      final orderTimer = entry.value;

      final items = itemRepository.getItems();
      final ingredients = items.whereType<Ingredient>();

      final cake = items.firstWhereOrNull(
        (item) => item is Cake && item.tier == tier,
      ) as Cake?;

      if (cake == null) continue;

      final baseCakePrice = Economy.calculateFullCakePrice(
        cake.baseSalePrice,
        tier,
        ingredients.toList(),
      );

      final orderCakeConfig = orderRepository.getOrderCakeConfigByTier(tier);

      if (orderCakeConfig == null) continue;

      final result = Order.tickOrderCreate(
        orderTimer,
        tier,
        cake.amount,
        baseCakePrice,
        orderRepository.getCustomerSatisfaction(),
        orderCakeConfig,
        decimalScale,
        tickRate,
        orderRepository.getRandomConfig(),
        random,
      );

      switch (result) {
        case TimerResult(:final value):
          newTimers[tier] = value;

        case CakeOrderResult(:final value):
          orderRepository.addOrder(value);
      }
    }

    orderRepository.setNewOrderTimers(newTimers);
  }

  void tickOrderTimer() {
    final newOrders = <CakeOrder>[];
    int customerSatisfaction = orderRepository.getCustomerSatisfaction();
    final randomConfig = orderRepository.getRandomConfig();

    for (final order in orderRepository.getOrders()) {
      final (newOrder, orderFailed) = Order.updateOrder(order, tickRate);
      if (orderFailed) {
        final orderCakeConfig = orderRepository.getOrderCakeConfigByTier(
          order.cakeTier,
        );
        if (orderCakeConfig == null) continue;
        customerSatisfaction = Order.calculateFailedOrderCustomerSatisfaction(
          order,
          customerSatisfaction,
          orderCakeConfig,
          randomConfig,
          random,
        );
      } else {
        newOrders.add(newOrder);
      }
    }

    orderRepository.setCustomerSatisfaction(customerSatisfaction);
    orderRepository.setOrders(newOrders);
  }

  void fulfillOrder(CakeOrder order) {
    final money = itemRepository.getItems().whereType<Money>().firstOrNull;

    if (money == null) return;

    final cake = itemRepository.getItems().whereType<Cake>().firstWhereOrNull(
      (cake) => cake.tier == order.cakeTier,
    );

    if (cake == null) return;

    if (cake.amount < order.amount.toDecimal()) return;

    final orderCakeConfig = orderRepository.getOrderCakeConfigByTier(
      order.cakeTier,
    );

    if (orderCakeConfig == null) return;

    final customerSatisfaction = orderRepository.getCustomerSatisfaction();

    orderRepository.removeOrderById(order.id);

    itemRepository.updateItems([
      cake.copyWith(amount: cake.amount - order.amount.toDecimal()),
      money.copyWith(amount: money.amount + order.salePrice),
    ]);

    orderRepository.setCustomerSatisfaction(
      Order.calculateFulfilledOrderCustomerSatisfaction(
        order,
        customerSatisfaction,
        orderCakeConfig,
        orderRepository.getRandomConfig(),
        random,
      ),
    );
  }

  bool bakeCake() {
    final ingredients = itemRepository
        .getItems()
        .whereType<Ingredient>()
        .toList();
    final ovenState = ovenRepository.getOvenState();
    if (ovenState.currentlyBakingCake != null ||
        !Oven.canBake(ovenState.selectedCake, ingredients)) {
      return false;
    }

    itemRepository.updateItems(
      Oven.subtractCakeRequirements(ovenState.selectedCake, ingredients)!,
    );

    ovenRepository.updateOvenState(
      ovenState.copyWith(currentlyBakingCake: ovenState.selectedCake),
    );

    return true;
  }

  bool buyIngredient(String itemId) {
    Ingredient? ingredient = itemRepository
        .getItems()
        .whereType<Ingredient>()
        .firstWhereOrNull((item) => item.itemId == itemId);
    if (ingredient == null) {
      return false;
    }

    Money money = itemRepository.getItems().whereType<Money>().first;

    final result = Economy.buyIngredient(
      money.amount,
      ingredient,
      decimalScale,
    );

    if (result == null) {
      return false;
    }

    final (newMoneyAmount, newIngredient) = result;

    itemRepository.updateItem(newIngredient);
    itemRepository.updateItem(money.copyWith(amount: newMoneyAmount));

    return true;
  }

  bool buyUpgrade(String upgradeId) {
    final Upgrade? upgrade = upgradeRepository.getUpgrades().firstWhereOrNull(
      (upgrade) => upgrade.upgradeId == upgradeId,
    );
    if (upgrade == null) return false;

    if (upgrade.level == upgrade.maxLevel) return false;

    final Cake? cake = itemRepository
        .getItems()
        .whereType<Cake>()
        .firstWhereOrNull((cake) => cake.tier == upgrade.cakeTier);
    if (cake == null || cake.amount < upgrade.price) return false;

    itemRepository.updateItem(
      cake.copyWith(amount: cake.amount - upgrade.price),
    );

    final leveledUpgrade = upgrade.copyWith(level: upgrade.level + 1);
    upgradeRepository.updateUpgrade(leveledUpgrade.applyFunctionality(this));

    return true;
  }

  void setSelectedCake(int cakeTier) {
    final List<int> cakeTiers = itemRepository.getItems().whereType<Cake>().map(
      (cake) {
        return cake.tier;
      },
    ).toList();
    if (cakeTiers.minOrNull == null) return;
    if (cakeTiers.min <= cakeTier && cakeTier <= cakeTiers.max) {
      ovenRepository.updateOvenState(
        ovenRepository.getOvenState().copyWith(selectedCake: cakeTier),
      );
    } else {
      ovenRepository.updateOvenState(
        ovenRepository.getOvenState().copyWith(selectedCake: cakeTiers.min),
      );
    }
  }

  void setAutoOvenEnabled(bool enabled) {
    final result = Oven.getAutoOven(upgradeRepository.getUpgrades());
    if (result == null) return;
    final (autoOven, functionality) = result;

    upgradeRepository.updateUpgrade(
      autoOven.copyWith(functionality: AutoOvenFunctionality(enabled: enabled)),
    );
  }

  void loadSave(Save save) {
    itemRepository.setItems(save.items);
    orderRepository.setCustomerSatisfaction(save.customerSatisfaction);
    orderRepository.setIsFirstOrder(save.isFirstOrder);
    orderRepository.setNewOrderTimers(save.newOrderTimers);
    orderRepository.setOrderCakeConfig(save.orderCakeConfigs);
    orderRepository.setOrders(save.orders);
    orderRepository.setRandomConfig(save.randomConfig);
    ovenRepository.updateOvenState(save.ovenState);
    upgradeRepository.setUpgrades(save.upgrades);
  }

  void createSave(Save save) => Save(
    items: itemRepository.getItems(),
    customerSatisfaction: orderRepository.getCustomerSatisfaction(),
    isFirstOrder: orderRepository.getIsFirstOrder(),
    newOrderTimers: orderRepository.getNewOrderTimers(),
    orderCakeConfigs: orderRepository.getOrderCakeConfig(),
    orders: orderRepository.getOrders(),
    randomConfig: orderRepository.getRandomConfig(),
    ovenState: ovenRepository.getOvenState(),
    upgrades: upgradeRepository.getUpgrades(),
  );

  void dispose() {
    stop();
    _lifecycleListener.dispose();
  }
}
