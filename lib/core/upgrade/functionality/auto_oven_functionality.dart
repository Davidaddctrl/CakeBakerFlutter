part of "upgrade_functionality.dart";

@MappableClass(includeCustomMappers: [DecimalMapper()])
class AutoOvenFunctionality extends UpgradeFunctionality
    with AutoOvenFunctionalityMappable {
  final bool enabled;

  AutoOvenFunctionality({required this.enabled});

  @override
  (AutoOvenFunctionality, Upgrade) executeFunctionality<
    U extends UpgradeFunctionality
  >(Upgrade upgrade, CakeBakerLogicController controller) {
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
