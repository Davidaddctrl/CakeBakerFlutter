part of "upgrade_functionality.dart";

class FasterOvenFunctionality
    extends EffectFunctionality<FasterOvenFunctionality> {
  @override
  (FasterOvenFunctionality, Upgrade<U>) executeFunctionality<
    U extends UpgradeFunctionality<U>
  >(Upgrade<U> upgrade, CakeBakerLogicController controller) {
    return (this, upgrade);
  }

  @override
  BakeTimeStatistic calculateStatistic(Upgrade upgrade, CakeBakerLogicController controller) {
    final oldTime = 5.0 - (upgrade.level.toDouble() / 10.0);
    return BakeTimeStatistic(oldTime: oldTime, newTime: oldTime - 0.1);
  }
}
