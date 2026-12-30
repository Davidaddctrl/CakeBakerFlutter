import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/ui/components/themable_image.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/utils/format.dart';
import 'package:material_ui/material_ui.dart';

class ItemAmountDisplay extends StatelessWidget {
  final Item item;

  const ItemAmountDisplay({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final textPainter = TextPainter(
      text: TextSpan(text: 'A\nA', style: theme.typography.verySmallBody),
      textDirection: TextDirection.ltr,
    )..layout();

    final labelHeight = textPainter.height;
    final hasMultilineName = item.name.contains(" ");
    final multilineName = item.name.replaceAll(" ", "\n");
    final imageHeight = item.useSmallImage
        ? theme.sizes.smallItemImageHeight
        : theme.sizes.largeItemImageHeight;

    return ConstrainedBox(
      constraints: BoxConstraints(minWidth: theme.sizes.itemAmountDisplayMinWidth),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: theme.spacing.medium,
        children: [
          Container(
            height: labelHeight,
            alignment: Alignment.topCenter,
            child: Text(
              multilineName,
              textAlign: TextAlign.center,
              style: (hasMultilineName
                  ? theme.typography.verySmallBody
                  : theme.typography.smallBody),
            ),
          ),
          Container(
            height: theme.sizes.largeItemImageHeight,
            alignment: Alignment.center,
            child: ThemableImage(
              item.imageId,
              height: imageHeight,
              fit: BoxFit.fitHeight,
            ),
          ),
          Text(
            "Amount",
            textAlign: TextAlign.center,
            style: theme.typography.smallBody,
          ),
          Text(
            formatEng(item.amount),
            textAlign: TextAlign.center,
            style: theme.typography.smallBody,
          ),
        ],
      ),
    );
  }
}
