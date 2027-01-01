import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_container.dart';
import 'package:cake_baker/ui/screens/kitchen/cake_requirement_item.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:collection/collection.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

class RecipePanel extends StatelessWidget {
  final Map<int, Cake> cakes;
  final List<Ingredient> ingredients;
  final int selectedCake;
  final void Function(int cakeTier) setSelectedCake;

  const RecipePanel({
    super.key,
    required this.cakes,
    required this.ingredients,
    required this.selectedCake,
    required this.setSelectedCake,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final maxTier = cakes.keys.maxOrNull;
    final minTier = cakes.keys.minOrNull;
    return Expanded(
      child: ThemableContainer(
        containerTheme: theme.containers.primaryLargeScaled,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              cakes[selectedCake]?.name ?? "Cake Tier $selectedCake",
              style: theme.typography.subtitle.merge(
                TextStyle(decoration: TextDecoration.underline),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: theme.spacing.large),
            if (ingredients.isNotEmpty)
              ...ingredients
                  .map((ingredient) {
                    final requirement =
                        ingredient.cakeRequirements[selectedCake] ?? Decimal.zero;

                    if (requirement == Decimal.zero) {
                      return null;
                    }

                    final requirementMet = ingredient.amount >= requirement;

                    return CakeRequirementItem(requirement: requirement, requirementMet: requirementMet, ingredientName: ingredient.name);
                  })
                  .nonNulls,
            Spacer(),
            Row(
              spacing: theme.spacing.medium,
              children: [
                Expanded(
                  child: ThemableButton(
                    onPressed: () {
                      setSelectedCake(selectedCake - 1);
                    },
                    buttonTheme: theme.buttons.primarySmallScaled,
                    enabled: selectedCake != minTier && minTier != null,
                    child: Text("Previous"),
                  ),
                ),
                Expanded(
                  child: ThemableButton(
                    onPressed: () {
                      setSelectedCake(selectedCake + 1);
                    },
                    buttonTheme: theme.buttons.primarySmallScaled,
                    enabled: selectedCake != maxTier && maxTier != null,
                    child: Text("Next"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
