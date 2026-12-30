import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:flutter/foundation.dart';

class UpgradeShopViewmodel {
  final CakeBakerLogicController _controller;

  UpgradeShopViewmodel(this._controller);

  ValueListenable<List<Upgrade>> get upgrades =>
      _controller.upgradeRepository.upgrades;
  ValueListenable<List<Item>> get items => _controller.itemRepository.items;

  void buyUpgrade(String upgradeId) {
    _controller.buyUpgrade(upgradeId);
  }
}
