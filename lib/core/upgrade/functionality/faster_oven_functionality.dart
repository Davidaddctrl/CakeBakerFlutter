part of "upgrade_functionality.dart";

@MappableClass(includeCustomMappers: [DecimalMapper()])
class FasterOvenFunctionality
    extends UpgradeFunctionality
    with FasterOvenFunctionalityMappable {
  @override
  (FasterOvenFunctionality, Upgrade) executeFunctionality<
    U extends UpgradeFunctionality
  >(Upgrade upgrade, CakeBakerLogicController controller) {
    return (this, upgrade);
  }

  @override
  BakeTimeStatistic calculateStatistic(
    Upgrade upgrade,
    CakeBakerLogicController controller,
  ) {
    final oldTime = 5.0 - (upgrade.level.toDouble() / 10.0);
    return BakeTimeStatistic(oldTime: oldTime, newTime: oldTime - 0.1);
  }
}
