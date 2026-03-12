import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';
import 'core/constants/app_colors.dart';
import 'core/constants/token_prices.dart';
import 'core/helpers/get_storage_helper.dart';
import 'core/services/revenue_cat_service.dart';
import 'core/helpers/navigation_helper.dart';
import 'screens/splash/splash_view.dart';
import 'screens/splash/splash_viewmodel.dart';
import 'screens/onboard/onboard_viewmodel.dart';
import 'screens/paywall/paywall_viewmodel.dart';
import 'screens/main_tab/main_tab_viewmodel.dart';
import 'screens/home/home_viewmodel.dart';
import 'screens/history/history_viewmodel.dart';
import 'screens/new_create_video/new_create_video_viewmodel.dart';
import 'screens/my_favorites/my_favorites_viewmodel.dart';
import 'screens/settings/settings_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await GetStorageHelper.init();
  await GetStorageHelper().ensureUserId();
  await RevenueCatService().init(); // RevenueCat başlat, userId güncelle
  TokenPrices.fetchFromServer(); // Arka planda çek, beklemeden devam et

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.background,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const VibeAIApp());
}

class VibeAIApp extends StatelessWidget {
  const VibeAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SplashViewModel()),
        ChangeNotifierProvider(create: (_) => OnboardViewModel()),
        ChangeNotifierProvider(create: (_) => PaywallViewModel()),
        ChangeNotifierProvider(create: (_) => MainTabViewModel()),
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => HistoryViewModel()),
        ChangeNotifierProvider(create: (_) => NewCreateVideoViewModel()),
        ChangeNotifierProvider(create: (_) => MyFavoritesViewModel()),
        ChangeNotifierProvider(create: (_) => SettingsViewModel()),
      ],
      child: MaterialApp(
        title: 'Vibe AI',
        debugShowCheckedModeBanner: false,
        navigatorKey: NavigationHelper.navigatorKey,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primary,
            secondary: AppColors.primaryLight,
            surface: AppColors.surface,
          ),
          fontFamily: 'SF Pro Display',
        ),
        home: const SplashView(),
      ),
    );
  }
}
