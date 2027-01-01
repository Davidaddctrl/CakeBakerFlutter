import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/upgrade/statistic/upgrade_statistic.dart';
import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:flutter/foundation.dart';

class UpgradeShopViewmodel {
  final CakeBakerLogicController _controller;
  final ValueNotifier<String> _currentPage = ValueNotifier("");

  UpgradeShopViewmodel(this._controller) {
    final upgradePages = _controller.upgradeRepository.upgradePages;
    upgradePages.addListener(_ensureSelectedPageExists);
    _ensureSelectedPageExists();
  }

  void _ensureSelectedPageExists() {
    if (pages.value.isNotEmpty &&
        !pages.value.contains(currentPage.value)) {
      setPage(pages.value.first);
    }
  }

  ValueListenable<List<Upgrade>> get upgrades =>
      _controller.upgradeRepository.upgrades;
  ValueListenable<List<Item>> get items => _controller.itemRepository.items;
  ValueListenable<Map<int, Cake>> get cakes => _controller.itemRepository.cakes;
  ValueListenable<List<String>> get pages => _controller.upgradeRepository.upgradePages;
  late final ValueListenable<String> currentPage = _currentPage;

  void buyUpgrade(String upgradeId) {
    _controller.buyUpgrade(upgradeId);
  }

  void setPage(String page) {
    _currentPage.value = page;
  }

  UpgradeStatistic calculateStatistic(Upgrade upgrade) {
    return upgrade.functionality.calculateStatistic(upgrade, _controller);
  }
}
