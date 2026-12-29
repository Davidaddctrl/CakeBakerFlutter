import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/utils/format.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

class CakeRequirementItem extends StatelessWidget {
  final Decimal requirement;
  final bool requirementMet;
  final String ingredientName;

  const CakeRequirementItem({
    super.key,
    required this.requirement,
    required this.requirementMet,
    required this.ingredientName,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                "•${formatEng(requirement)} $ingredientName",
                textAlign: TextAlign.start,
                style: theme.typography.mediumBody,
                softWrap: true,
                overflow: TextOverflow.visible,
              ),
            ),
            if (requirementMet)
              Image.asset(
                "assets/images/tick.png",
                height: theme.sizes.recipeIconSize,
                fit: BoxFit.fitHeight,
                filterQuality: FilterQuality.none,
              )
            else
              Image.asset(
                "assets/images/cross.png",
                height: theme.sizes.recipeIconSize,
                fit: BoxFit.fitHeight,
                filterQuality: FilterQuality.none,
              ),
          ],
        ),
        SizedBox(height: theme.spacing.medium),
      ],
    );
  }
}
