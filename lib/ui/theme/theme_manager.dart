import 'package:cake_baker/ui/theme/app_theme.dart';
import 'package:cake_baker/ui/theme/app_theme_image.dart';
import 'package:cake_baker/ui/theme/app_themes.dart';
import 'package:cake_baker/ui/theme/image/image_theme_data.dart';
import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';

class ThemeManager extends ChangeNotifier {
  AppTheme _current = AppThemes.defaultTheme;

  AppTheme get current => _current;

  void setTheme(AppTheme theme) {
    _current = theme;
    notifyListeners();
  }

  void loadImages(Map<String, ImageThemeData> baseImageData) {
    final entries = baseImageData.entries.toList();
    Future.wait(entries.map((entry) => entry.value.load())).then((images) {
      final Map<String, AppThemeImage> imageMap = Map.fromEntries(
        images.mapIndexed((index, image) {
          final entry = entries[index];

          return MapEntry(
            entry.key,
            AppThemeImage(
              image: image,
              filterQuality: entry.value.filterQuality,
            ),
          );
        }),
      );

      setTheme(current.copyWith(imageMap: imageMap));
    });
  }
}
