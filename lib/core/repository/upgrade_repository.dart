import 'package:cake_baker/core/save/save.dart';
import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:cake_baker/utils/derived_value_notifier.dart';
import 'package:material_ui/material_ui.dart';

class UpgradeRepository {
  final ValueNotifier<List<Upgrade>> upgrades = ValueNotifier(Save.upgrades);
  late final DerivedValueNotifier<List<Upgrade>, List<String>> upgradePages =
      DerivedValueNotifier(
        upgrades,
        (upgrades) =>
            upgrades.map((upgrade) => upgrade.pageId).toSet().toList(),
      );

  List<Upgrade> getUpgrades() => upgrades.value;

  void setUpgrades(List<Upgrade> upgrades) => this.upgrades.value = upgrades;

  void updateUpgrade(Upgrade upgrade) => setUpgrades(
    upgrades.value
        .map(
          (thisUpgrade) => thisUpgrade.upgradeId == upgrade.upgradeId
              ? upgrade
              : thisUpgrade,
        )
        .toList(),
  );

  void dispose() {
    upgrades.dispose();
  }
}
