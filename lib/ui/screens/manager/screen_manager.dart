import 'package:material_ui/material_ui.dart';

import 'screen_type.dart';

class ScreenManager extends ChangeNotifier {
  CakeBakerScreen _currentScreen = CakeBakerScreen.upgradeShopScreen;

  CakeBakerScreen get currentScreen => _currentScreen;

  void show(CakeBakerScreen screen) {
    if (_currentScreen == screen) return;

    _currentScreen = screen;
    notifyListeners();
  }
}