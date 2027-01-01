import 'package:cake_baker/ui/theme/app_button_theme.dart';
import 'package:cake_baker/ui/theme/app_container_theme.dart';
import 'package:cake_baker/ui/theme/app_progressbar_theme.dart';
import 'package:cake_baker/ui/theme/app_theme.dart';
import 'package:cake_baker/ui/theme/image/image_theme_data.dart';
import 'package:cake_baker/ui/theme/app_switch_button_theme.dart';
import 'package:material_ui/material_ui.dart';

class AppThemes {
  static final names = [
    "butter",
    "egg",
    "flour",
    "sugar",
    "vanilla_extract",
    "baking_powder",
    "cocoa_powder",
    "honey_pot",
    "vanilla_cake",
    "chocolate_cake",
    "honey_cake",
    "money",
    "tick",
    "cross",
    "oven",
    "upgrade_shop",
    "ingredient_shop",
    "face_sad",
    "face_neutral_sad",
    "face_neutral",
    "face_medium",
    "face_happy",
    "hamburger",
  ];

  static Map<String, ImageThemeData> defaultBaseImages = Map.fromEntries(
    names.map(
      (name) => MapEntry(
        name,
        AssetImageData(
          path: "assets/images/$name.png",
          filterQuality: FilterQuality.none,
        ),
      ),
    ),
  );

  static AppTheme defaultTheme = AppTheme(
    buttons: AppButtonThemes(
      primaryLargeScaled: AppButtonTheme(
        enabledShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
          side: BorderSide(color: Color.fromRGBO(0, 0, 0, 1.0), width: 8.0),
        ),
        disabledShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
          side: BorderSide(color: Color.fromRGBO(53, 57, 62, 1.0), width: 8.0),
        ),
        padding: EdgeInsets.all(16.0),
        boxConstraints: BoxConstraints(),
        enabledContainerColor: Color.fromRGBO(8, 160, 69, 1.0),
        disabledContainerColor: Color.fromRGBO(37, 41, 46, 1.0),
        enabledTextStyle: TextStyle(
          color: Color.fromRGBO(255, 255, 255, 1.0),
          fontSize: 60.0,
          fontFamily: "VCR OSD MONO",
          height: 1.0,
        ),
        disabledTextStyle: TextStyle(
          color: Color.fromRGBO(128, 128, 128, 1.0),
          fontSize: 60.0,
          fontFamily: "VCR OSD MONO",
          height: 1.0,
        ),
        pressedOverlayColor: Colors.black.withValues(alpha: 0.1),
        hoveredOverlayColor: Colors.black.withValues(alpha: 0.07),
        focusedOverlayColor: Colors.black.withValues(alpha: 0.07),
      ),
      primarySmallScaled: AppButtonTheme(
        enabledShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
          side: BorderSide(color: Color.fromRGBO(0, 0, 0, 1.0), width: 4.0),
        ),
        disabledShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
          side: BorderSide(color: Color.fromRGBO(53, 57, 62, 1.0), width: 4.0),
        ),
        padding: EdgeInsets.all(8.0),
        boxConstraints: BoxConstraints(),
        enabledContainerColor: Color.fromRGBO(8, 160, 69, 1.0),
        disabledContainerColor: Color.fromRGBO(37, 41, 46, 1.0),
        enabledTextStyle: TextStyle(
          color: Color.fromRGBO(255, 255, 255, 1.0),
          fontSize: 36.0,
          fontFamily: "VCR OSD MONO",
          height: 1.0,
        ),
        disabledTextStyle: TextStyle(
          color: Color.fromRGBO(128, 128, 128, 1.0),
          fontSize: 36.0,
          fontFamily: "VCR OSD MONO",
          height: 1.0,
        ),
        pressedOverlayColor: Colors.black.withValues(alpha: 0.1),
        hoveredOverlayColor: Colors.black.withValues(alpha: 0.07),
        focusedOverlayColor: Colors.black.withValues(alpha: 0.07),
      ),
      secondarySmallScaled: AppButtonTheme(
        enabledShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12.0)),
          side: BorderSide(color: Color.fromRGBO(0, 0, 0, 1.0), width: 6.0),
        ),
        disabledShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12.0)),
          side: BorderSide(color: Color.fromRGBO(53, 57, 62, 1.0), width: 6.0),
        ),
        padding: EdgeInsets.fromLTRB(12, 8, 12, 8),
        boxConstraints: BoxConstraints(),
        enabledContainerColor: Color.fromRGBO(246, 255, 153, 1.0),
        disabledContainerColor: Color.fromRGBO(37, 41, 46, 1.0),
        enabledTextStyle: TextStyle(
          color: Color.fromRGBO(0, 0, 0, 1.0),
          fontSize: 28.0,
          fontFamily: "VCR OSD MONO",
          height: 1.0,
        ),
        disabledTextStyle: TextStyle(
          color: Color.fromRGBO(128, 128, 128, 1.0),
          fontSize: 28.0,
          fontFamily: "VCR OSD MONO",
          height: 1.0,
        ),
        pressedOverlayColor: Colors.black.withValues(alpha: 0.1),
        hoveredOverlayColor: Colors.black.withValues(alpha: 0.07),
        focusedOverlayColor: Colors.black.withValues(alpha: 0.07),
      ),
      transparent: AppButtonTheme(
        enabledShape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16.0),
        ),
        disabledShape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16.0),
        ),
        padding: EdgeInsets.all(8.0),
        boxConstraints: BoxConstraints(),
        enabledContainerColor: Color.fromRGBO(0, 0, 0, 0.0),
        disabledContainerColor: Color.fromRGBO(0, 0, 0, 0.0),
        enabledTextStyle: TextStyle(),
        disabledTextStyle: TextStyle(),
        pressedOverlayColor: Colors.black.withValues(alpha: 0.1),
        hoveredOverlayColor: Colors.black.withValues(alpha: 0.07),
        focusedOverlayColor: Colors.black.withValues(alpha: 0.07),
      ),
      transparentCircular: AppButtonTheme(
        enabledShape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(32.0),
        ),
        disabledShape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(32.0),
        ),
        padding: EdgeInsets.all(16.0),
        boxConstraints: BoxConstraints(),
        enabledContainerColor: Color.fromRGBO(0, 0, 0, 0.0),
        disabledContainerColor: Color.fromRGBO(0, 0, 0, 0.0),
        enabledTextStyle: TextStyle(),
        disabledTextStyle: TextStyle(),
        pressedOverlayColor: Colors.black.withValues(alpha: 0.1),
        hoveredOverlayColor: Colors.black.withValues(alpha: 0.07),
        focusedOverlayColor: Colors.black.withValues(alpha: 0.07),
      ),
    ),
    containers: AppContainerThemes(
      primaryLargeScaled: AppContainerTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
          side: BorderSide(color: Color.fromRGBO(0, 0, 0, 1.0), width: 8.0),
        ),
        padding: EdgeInsets.all(16),
        containerColor: Color.fromRGBO(246, 255, 153, 1.0),
        contentColor: Color.fromRGBO(0, 0, 0, 1.0),
      ),
      primarySmallScaled: AppContainerTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
          side: BorderSide(color: Color.fromRGBO(0, 0, 0, 1.0), width: 8.0),
        ),
        padding: EdgeInsets.all(8),
        containerColor: Color.fromRGBO(246, 255, 153, 1.0),
        contentColor: Color.fromRGBO(0, 0, 0, 1.0),
      ),
      secondarySmallScaled: AppContainerTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
          side: BorderSide(color: Color.fromRGBO(0, 0, 0, 1.0), width: 6.0),
        ),
        padding: EdgeInsets.all(12),
        containerColor: Color.fromRGBO(8, 160, 69, 1.0),
        contentColor: Color.fromRGBO(255, 255, 255, 1.0),
      ),
    ),
    spacing: AppSpacing(
      extraLarge: 32.0,
      large: 16.0,
      mediumLarge: 12,
      medium: 8.0,
    ),
    sizes: AppSizes(
      menuButtonWidth: 480,
      largeItemImageHeight: 96,
      smallItemImageHeight: 48,
      itemAmountDisplayMinWidth: 128,
      largeImageButtonWidth: 280,
      recipeIconSize: 36,
      buyableItemHeight: 112,
      priceTagMinWidth: 200,
      buyButtonWidth: 180,
      orderProgressBarWidth: 320,
      satisfactionIconHeight: 48,
      selectionViewMinimumOptionWidth: 360,
      upgradeDisplayWidth: 480,
      upgradeDisplayImageHeight: 192,
      upgradeDisplayButtonWidth: 180,
      hamburgerButtonWidth: 36,
    ),
    padding: AppPadding(large: 16, medium: 8),
    typography: AppTypography(
      title: TextStyle(fontSize: 72.0, fontFamily: "VCR OSD MONO", height: 1.0),
      largeBody: TextStyle(
        fontSize: 48,
        fontFamily: "VCR OSD MONO",
        height: 1.0,
      ),
      subtitle: TextStyle(
        fontSize: 40,
        fontFamily: "VCR OSD MONO",
        height: 1.0,
      ),
      mediumBody: TextStyle(
        fontSize: 36,
        fontFamily: "VCR OSD MONO",
        height: 1.0,
      ),
      smallBody: TextStyle(
        fontSize: 32.0,
        fontFamily: "VCR OSD MONO",
        height: 1.0,
      ),
      verySmallBody: TextStyle(
        fontSize: 22.0,
        fontFamily: "VCR OSD MONO",
        height: 1.0,
      ),
    ),
    progressbarTheme: AppProgressbarTheme(
      minHeight: 48,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(48.0)),
        side: BorderSide(color: Color.fromRGBO(0, 0, 0, 1.0), width: 8.0),
      ),
      backgroundColor: Color.fromRGBO(127, 127, 127, 1.0),
      fillColor: Color.fromRGBO(255, 127, 0, 1.0),
      textStyle: TextStyle(
        fontSize: 20.0,
        fontFamily: "VCR OSD MONO",
        height: 1.0,
        color: Color.fromRGBO(255, 255, 255, 1.0),
      ),
    ),
    switchButtonTheme: AppSwitchButtonTheme(
      height: 48.0,
      enabledShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(4.0)),
        side: BorderSide(color: Color.fromRGBO(0, 0, 0, 1.0), width: 8.0),
      ),
      disabledShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(4.0)),
        side: BorderSide(color: Color.fromRGBO(0, 0, 0, 1.0), width: 8.0),
      ),
      containerColor: Color.fromRGBO(0, 0, 0, 1.0),
      disabledContainerColor: Color.fromRGBO(0, 0, 0, 1.0),
      offSelectedContainerColor: Color.fromRGBO(255, 0, 0, 1.0),
      offUnselectedContainerColor: Color.fromRGBO(255, 0, 0, 0.3),
      offSelectedTextColor: Color.fromRGBO(255, 255, 255, 1.0),
      offUnselectedTextColor: Color.fromRGBO(255, 255, 255, 0.3),
      onSelectedContainerColor: Color.fromRGBO(58, 158, 0, 1.0),
      onUnselectedContainerColor: Color.fromRGBO(58, 158, 0, 0.3),
      onSelectedTextColor: Color.fromRGBO(255, 255, 255, 1.0),
      onUnselectedTextColor: Color.fromRGBO(255, 255, 255, 0.3),
      pressedOverlayColor: Colors.black.withValues(alpha: 0.1),
      hoveredOverlayColor: Colors.black.withValues(alpha: 0.07),
      focusedOverlayColor: Colors.black.withValues(alpha: 0.07),
    ),
    scrollbarTheme: AppScrollbarTheme(
      thumbColor: Color.fromRGBO(8, 160, 69, 1.0),
      thickness: 24,
      radius: 4,
    ),
    imageMap: {},
    backgroundColor: Color.fromRGBO(0, 120, 255, 1.0),
    onBackground: Color.fromRGBO(255, 255, 255, 1.0),
    selectionViewSelectedOptionColor: Color.fromRGBO(8, 160, 69, 1.0),
  );
}
