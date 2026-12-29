import 'dart:io';

import 'package:cake_baker/ui/components/background.dart';
import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/screens/manager/screen_manager.dart';
import 'package:cake_baker/ui/screens/manager/screen_type.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    final screens = context.watch<ScreenManager>();
    return Background(
      child: Column(
        spacing: theme.spacing.large,
        children: [
          Text(
            "Cake Baker",
            style: theme.typography.title,
          ),
          SizedBox(height: theme.spacing.extraLarge - theme.spacing.large * 2),
          SizedBox(
            width: theme.sizes.menuButtonWidth,
            child: ThemableButton(
              onPressed: () {
                screens.show(CakeBakerScreen.kitchenScreen);
              },
              buttonTheme: theme.buttons.primaryLargeScaled,
              child: Center(child: Text("Play")),
            ),
          ),
          if (!kIsWeb && !Platform.isIOS)
            SizedBox(
              width: theme.sizes.menuButtonWidth,
              child: ThemableButton(
                onPressed: () {
                  if (Platform.isAndroid) {
                    SystemNavigator.pop();
                  } else {
                    exit(0);
                  }
                },
                buttonTheme: theme.buttons.primaryLargeScaled,
                child: Center(child: Text("Quit")),
              ),
            )
          else
            Spacer(),
        ],
      ),
    );
  }
}
