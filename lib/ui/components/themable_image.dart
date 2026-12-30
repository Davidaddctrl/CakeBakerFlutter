import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:material_ui/material_ui.dart';

class ThemableImage extends StatelessWidget {
  final String imageId;
  final double? width;
  final double? height;
  final BoxFit? fit;

  const ThemableImage(this.imageId, {
    super.key,
    this.width,
    this.height,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final image = theme.getImage(imageId);
    return RawImage(
      image: image.image,
      filterQuality: image.filterQuality,
      width: width,
      height: height,
      fit: fit,
    );
  }
}
