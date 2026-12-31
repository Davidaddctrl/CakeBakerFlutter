part of "upgrade_functionality.dart";

class AutoOvenFunctionality extends EffectFunctionality<AutoOvenFunctionality> {
  final bool enabled;

  AutoOvenFunctionality({required this.enabled});

  @override
  (AutoOvenFunctionality, Upgrade<U>) executeFunctionality<
    U extends UpgradeFunctionality<U>
  >(Upgrade<U> upgrade, CakeBakerLogicController controller) {
    return (this, upgrade);
  }

  @override
  LockedUnlockedStatistic calculateStatistic(
    Upgrade upgrade,
    CakeBakerLogicController controller,
  ) {
    return const LockedUnlockedStatistic(label: "Auto Oven");
  }
}
