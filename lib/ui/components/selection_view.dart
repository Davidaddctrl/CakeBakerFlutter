import 'package:cake_baker/ui/components/flex_wrap.dart';
import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_container.dart';
import 'package:cake_baker/ui/components/themable_scrollview.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:material_ui/material_ui.dart';

class SelectionView extends StatelessWidget {
  final List<String> options;
  final String selectedOption;
  final double scrollSideSpace;
  final Function(String) selectOption;

  const SelectionView({
    super.key,
    required this.options,
    required this.selectedOption,
    required this.scrollSideSpace,
    required this.selectOption,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    return ThemableContainer(
      containerTheme: theme.containers.primaryLargeScaled,
      child: ThemableScrollView(
        scrollDirection: Axis.vertical,
        sideSpace: scrollSideSpace,
        child: FlexWrap(
          minWidth: theme.sizes.selectionViewMinimumOptionWidth,
          spacing: theme.spacing.medium,
          children: options
              .map(
                (option) => ThemableButton(
                  onPressed: () {
                    selectOption(option);
                  },
                  buttonTheme: theme.buttons.transparent,
                  child: Text(
                    option,
                    style: theme.typography.mediumBody.copyWith(
                      color: selectedOption == option
                          ? theme.selectionViewSelectedOptionColor
                          : theme.containers.primaryLargeScaled.contentColor,
                      fontWeight: selectedOption == option
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
