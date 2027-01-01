import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:cake_baker/ui/theme/app_theme.dart';
import 'package:decimal/decimal.dart';

sealed class UpgradeStatistic {
  const UpgradeStatistic();

  String getLabel(AppTheme theme, Upgrade upgrade);
  String getChange(AppTheme theme, Upgrade upgrade);
}

class NoStatistic extends UpgradeStatistic {
  @override
  String getLabel(AppTheme theme, Upgrade upgrade) {
    return " ";
  }

  @override
  String getChange(AppTheme theme, Upgrade upgrade) {
    return " ";
  }
}

class LockedUnlockedStatistic extends UpgradeStatistic {
  final String label;

  const LockedUnlockedStatistic({required this.label});

  @override
  String getLabel(AppTheme theme, Upgrade upgrade) {
    return label;
  }

  @override
  String getChange(AppTheme theme, Upgrade upgrade) {
    return upgrade.maxLevel == upgrade.level ? "Unlocked" : "Locked -> Unlocked";
  }
}

class BakeTimeStatistic extends UpgradeStatistic {
  final double oldTime;
  final double newTime;

  const BakeTimeStatistic({required this.oldTime, required this.newTime});

  @override
  String getLabel(AppTheme theme, Upgrade upgrade) {
    return "Bake Time";
  }

  @override
  String getChange(AppTheme theme, Upgrade upgrade) {
    return upgrade.maxLevel == upgrade.level
        ? "${oldTime.toStringAsFixed(1)}s"
        : "${oldTime.toStringAsFixed(1)}s -> ${newTime.toStringAsFixed(1)}s";
  }
}

class DecimalChangeStatistic extends UpgradeStatistic {
  final String label;
  final Decimal oldDecimal;
  final Decimal newDecimal;

  const DecimalChangeStatistic({
    required this.label,
    required this.oldDecimal,
    required this.newDecimal,
  });

  @override
  String getLabel(AppTheme theme, Upgrade upgrade) {
    return label;
  }

  @override
  String getChange(AppTheme theme, Upgrade upgrade) {
    return upgrade.maxLevel == upgrade.level
        ? " "
        : "${oldDecimal.toStringAsFixed(1)} -> ${newDecimal.toStringAsFixed(1)}";
  }
}
