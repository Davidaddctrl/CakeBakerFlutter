import 'package:cake_baker/ui/theme/app_theme.dart';

sealed class UpgradeStatistic {
  abstract final String label;

  const UpgradeStatistic();

  String getChange(AppTheme theme, bool maxLevel);
}

class NoStatistic extends UpgradeStatistic {
  @override
  final String label = " ";

  @override
  String getChange(AppTheme theme, bool maxLevel) {
    return " ";
  }
}

class LockedUnlockedStatistic extends UpgradeStatistic {
  @override
  final String label;

  const LockedUnlockedStatistic({required this.label});

  @override
  String getChange(AppTheme theme, bool maxLevel) {
    return maxLevel ? "Unlocked" : "Locked -> Unlocked";
  }
}

class BakeTimeStatistic extends UpgradeStatistic {
  @override
  final String label = "Bake Time";
  final double oldTime;
  final double newTime;

  const BakeTimeStatistic({required this.oldTime, required this.newTime});

  @override
  String getChange(AppTheme theme, bool maxLevel) {
    return maxLevel
        ? "${oldTime.toStringAsFixed(1)}s"
        : "${oldTime.toStringAsFixed(1)}s -> ${newTime.toStringAsFixed(1)}s";
  }
}
