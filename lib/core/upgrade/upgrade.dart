import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/core/upgrade/functionality/upgrade_functionality.dart';
import 'package:decimal/decimal.dart';

//Order of functionality application: level, direct effect, price growth
class Upgrade<T extends UpgradeFunctionality<T>> {
  final String upgradeId;
  final String pageId;
  final String name;
  final String imageId;
  final Decimal price;
  final int cakeTier;
  final int level;
  final int? maxLevel;
  final T functionality;

  static const _undefined = Object();

  const Upgrade({
    required this.upgradeId,
    required this.pageId,
    required this.name,
    required this.imageId,
    required this.price,
    required this.cakeTier,
    required this.level,
    required this.maxLevel,
    required this.functionality,
  });

  Upgrade<T> applyFunctionality(CakeBakerLogicController controller) {
    final (newFunctionality, newUpgrade) = functionality.executeFunctionality(
      this,
      controller,
    );
    return newUpgrade.copyWith(functionality: newFunctionality);
  }

  Upgrade<T> copyWith({
    String? upgradeId,
    String? pageId,
    String? name,
    String? imageId,
    Decimal? price,
    int? cakeTier,
    int? level,
    Object? maxLevel = _undefined,
    T? functionality,
  }) {
    return Upgrade(
      upgradeId: upgradeId ?? this.upgradeId,
      pageId: pageId ?? this.pageId,
      name: name ?? this.name,
      imageId: imageId ?? this.imageId,
      price: price ?? this.price,
      cakeTier: cakeTier ?? this.cakeTier,
      level: level ?? this.level,
      maxLevel: identical(maxLevel, _undefined)
          ? this.maxLevel
          : maxLevel as int?,
      functionality: functionality ?? this.functionality,
    );
  }
}
