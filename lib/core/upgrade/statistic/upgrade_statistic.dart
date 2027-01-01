import 'package:cake_baker/core/upgrade/upgrade.dart';
import 'package:cake_baker/ui/theme/app_theme.dart';
import 'package:cake_baker/utils/format.dart';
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

class PriceChangeStatistic extends UpgradeStatistic {
  final String label;
  final Decimal oldPrice;
  final Decimal newPrice;

  const PriceChangeStatistic({
    required this.label,
    required this.oldPrice,
    required this.newPrice,
  });

  @override
  String getLabel(AppTheme theme, Upgrade upgrade) {
    return label;
  }

  @override
  String getChange(AppTheme theme, Upgrade upgrade) {
    if (upgrade.maxLevel == upgrade.level) return formatEng(oldPrice);
    return "\$${formatEng(oldPrice)} -> \$${formatEng(newPrice)}";
  }
}
