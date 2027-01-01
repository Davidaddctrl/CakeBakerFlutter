import 'package:cake_baker/ui/theme/app_button_theme.dart';
import 'package:cake_baker/ui/theme/app_container_theme.dart';
import 'package:cake_baker/ui/theme/app_progressbar_theme.dart';
import 'package:cake_baker/ui/theme/app_theme_image.dart';
import 'package:cake_baker/ui/theme/app_switch_button_theme.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static late AppThemeImage missing;

  final AppButtonThemes buttons;
  final AppContainerThemes containers;
  final AppSpacing spacing;
  final AppSizes sizes;
  final AppPadding padding;
  final AppTypography typography;
  final AppProgressbarTheme progressbarTheme;
  final AppSwitchButtonTheme switchButtonTheme;
  final AppScrollbarTheme scrollbarTheme;
  final Map<String, AppThemeImage> imageMap;
  final Color backgroundColor;
  final Color onBackground;
  final Color selectionViewSelectedOptionColor;

  const AppTheme({
    required this.buttons,
    required this.containers,
    required this.spacing,
    required this.sizes,
    required this.padding,
    required this.typography,
    required this.progressbarTheme,
    required this.switchButtonTheme,
    required this.backgroundColor,
    required this.imageMap,
    required this.scrollbarTheme,
    required this.onBackground,
    required this.selectionViewSelectedOptionColor,
  });

  AppTheme copyWith({
    AppButtonThemes? buttons,
    AppContainerThemes? containers,
    AppSpacing? spacing,
    AppSizes? sizes,
    AppPadding? padding,
    AppTypography? typography,
    AppProgressbarTheme? progressbarTheme,
    AppSwitchButtonTheme? switchButtonTheme,
    AppScrollbarTheme? scrollbarTheme,
    Map<String, AppThemeImage>? imageMap,
    Color? backgroundColor,
    Color? onBackground,
    Color? selectionViewSelectedOptionColor,
  }) {
    return AppTheme(
      buttons: buttons ?? this.buttons,
      containers: containers ?? this.containers,
      spacing: spacing ?? this.spacing,
      sizes: sizes ?? this.sizes,
      padding: padding ?? this.padding,
      typography: typography ?? this.typography,
      progressbarTheme: progressbarTheme ?? this.progressbarTheme,
      switchButtonTheme: switchButtonTheme ?? this.switchButtonTheme,
      scrollbarTheme: scrollbarTheme ?? this.scrollbarTheme,
      imageMap: imageMap ?? this.imageMap,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      onBackground: onBackground ?? this.onBackground,
      selectionViewSelectedOptionColor:
          selectionViewSelectedOptionColor ??
          this.selectionViewSelectedOptionColor,
    );
  }

  AppThemeImage getImage(String imageId) {
    return imageMap[imageId] ?? missing;
  }
}

class AppButtonThemes {
  final AppButtonTheme primaryLargeScaled;
  final AppButtonTheme primarySmallScaled;
  final AppButtonTheme secondarySmallScaled;
  final AppButtonTheme transparent;
  final AppButtonTheme transparentCircular;

  const AppButtonThemes({
    required this.primaryLargeScaled,
    required this.primarySmallScaled,
    required this.secondarySmallScaled,
    required this.transparent,
    required this.transparentCircular,
  });
}

class AppContainerThemes {
  final AppContainerTheme primaryLargeScaled;
  final AppContainerTheme primarySmallScaled;
  final AppContainerTheme secondarySmallScaled;

  const AppContainerThemes({
    required this.primaryLargeScaled,
    required this.primarySmallScaled,
    required this.secondarySmallScaled,
  });
}

class AppSpacing {
  final double extraLarge;
  final double large;
  final double mediumLarge;
  final double medium;

  const AppSpacing({
    required this.extraLarge,
    required this.large,
    required this.mediumLarge,
    required this.medium,
  });
}

class AppSizes {
  final double menuButtonWidth;
  final double largeItemImageHeight;
  final double smallItemImageHeight;
  final double itemAmountDisplayMinWidth;
  final double largeImageButtonWidth;
  final double recipeIconSize;
  final double buyableItemHeight;
  final double priceTagMinWidth;
  final double buyButtonWidth;
  final double orderProgressBarWidth;
  final double satisfactionIconHeight;
  final double selectionViewMinimumOptionWidth;
  final double upgradeDisplayWidth;
  final double upgradeDisplayImageHeight;
  final double upgradeDisplayButtonWidth;
  final double hamburgerButtonWidth;

  const AppSizes({
    required this.menuButtonWidth,
    required this.largeItemImageHeight,
    required this.smallItemImageHeight,
    required this.itemAmountDisplayMinWidth,
    required this.largeImageButtonWidth,
    required this.recipeIconSize,
    required this.buyableItemHeight,
    required this.priceTagMinWidth,
    required this.buyButtonWidth,
    required this.orderProgressBarWidth,
    required this.satisfactionIconHeight,
    required this.selectionViewMinimumOptionWidth,
    required this.upgradeDisplayWidth,
    required this.upgradeDisplayImageHeight,
    required this.upgradeDisplayButtonWidth,
    required this.hamburgerButtonWidth,
  });
}

class AppPadding {
  final double large;
  final double medium;

  const AppPadding({required this.large, required this.medium});
}

class AppTypography {
  final TextStyle title;
  final TextStyle largeBody;
  final TextStyle subtitle;
  final TextStyle mediumBody;
  final TextStyle smallBody;
  final TextStyle verySmallBody;

  const AppTypography({
    required this.title,
    required this.largeBody,
    required this.subtitle,
    required this.mediumBody,
    required this.smallBody,
    required this.verySmallBody,
  });
}

class AppScrollbarTheme {
  final Color thumbColor;
  final double thickness;
  final double radius;

  const AppScrollbarTheme({
    required this.thumbColor,
    required this.thickness,
    required this.radius,
  });
}
