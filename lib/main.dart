import 'package:cake_baker/core/repository/state_repository.dart';
import 'package:cake_baker/ui/components/scaled_viewport.dart';
import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/ui/screens/manager/screen_host.dart';
import 'package:cake_baker/ui/screens/manager/screen_manager.dart';
import 'package:cake_baker/ui/theme/app_theme.dart';
import 'package:cake_baker/ui/theme/app_theme_image.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/ui/theme/image/image_theme_data.dart';
import 'package:cake_baker/ui/theme/theme_manager.dart';
import 'package:cake_baker/viewmodels/ingredient_shop_viewmodel.dart';
import 'package:cake_baker/viewmodels/kitchen_viewmodel.dart';
import 'package:cake_baker/viewmodels/upgrade_shop_viewmodel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppTheme.missing = AppThemeImage(
    filterQuality: FilterQuality.none,
    image: (await AssetImageData(
      path: "assets/images/missing.png",
      filterQuality: FilterQuality.none,
    ).load())!,
  );

  runApp(
    MultiProvider(
      providers: [
        Provider<StateRepository>(
          create: (_) => StateRepository(),
          dispose: (_, repository) => repository.dispose(),
        ),

        ChangeNotifierProvider<ScreenManager>(create: (_) => ScreenManager()),

        ChangeNotifierProvider<ThemeManager>(create: (_) => ThemeManager()),

        ProxyProvider2<
          StateRepository,
          ScreenManager,
          CakeBakerLogicController
        >(
          update: (_, repository, screens, previous) =>
              previous ?? CakeBakerLogicController(repository, screens, 2),
          dispose: (_, controller) => controller.dispose(),
        ),

        ProxyProvider<CakeBakerLogicController, KitchenViewmodel>(
          update: (_, controller, previous) =>
              previous ?? KitchenViewmodel(controller),
        ),

        ProxyProvider<CakeBakerLogicController, IngredientShopViewmodel>(
          update: (_, controller, previous) =>
              previous ?? IngredientShopViewmodel(controller),
        ),

        ProxyProvider<CakeBakerLogicController, UpgradeShopViewmodel>(
          update: (_, controller, previous) =>
              previous ?? UpgradeShopViewmodel(controller),
        ),
      ],
      child: const CakeBakerApp(),
    ),
  );
}

class CakeBakerApp extends StatefulWidget {
  const CakeBakerApp({super.key});

  @override
  State<StatefulWidget> createState() => _CakeBakerAppState();
}

class _CakeBakerAppState extends State<CakeBakerApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeManager = context.watch<ThemeManager>();
    return ScaledViewport(
      logicalWidth: 2000,
      logicalHeight: 1280,
      child: AppThemeProvider(
        manager: themeManager,
        child: MaterialApp(
          home: ScreenHost(),
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
