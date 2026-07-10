import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_strings.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'providers/favorite_provider.dart';
import 'providers/quote_provider.dart';
import 'providers/theme_provider.dart';

import 'screens/about/about_screen.dart';
import 'screens/authors/authors_screen.dart';
import 'screens/categories/categories_screen.dart';
import 'screens/favorites/favorites_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/search/search_screen.dart';
import 'screens/settings/settings_screen.dart';
import 'screens/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Lock orientation to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Make status bar transparent
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  // Initialize providers
  await ThemeProvider.instance.init();
  await FavoriteProvider.instance.init();
  await QuoteProvider.instance.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: ThemeProvider.instance),
        ChangeNotifierProvider.value(value: FavoriteProvider.instance),
        ChangeNotifierProvider.value(value: QuoteProvider.instance),
      ],
      child: const RandomQuoteApp(),
    ),
  );
}

class RandomQuoteApp extends StatelessWidget {
  const RandomQuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.flutterThemeMode,
      theme: AppTheme.lightTheme(textScaleFactor: themeProvider.fontScale),
      darkTheme: AppTheme.darkTheme(textScaleFactor: themeProvider.fontScale),
      
      initialRoute: AppRoutes.splash,
      onGenerateRoute: (settings) {
        // Handle routes with arguments
        switch (settings.name) {
          case AppRoutes.splash:
            return MaterialPageRoute(builder: (_) => const SplashScreen());
          case AppRoutes.onboarding:
            return MaterialPageRoute(builder: (_) => const OnboardingScreen());
          case AppRoutes.home:
            return MaterialPageRoute(builder: (_) => const HomeScreen());
          case AppRoutes.favourites:
            return MaterialPageRoute(builder: (_) => const FavoritesScreen());
          case AppRoutes.categories:
            return MaterialPageRoute(builder: (_) => const CategoriesScreen());
          case AppRoutes.authors:
            return MaterialPageRoute(builder: (_) => const AuthorsScreen());
          case AppRoutes.search:
            final args = settings.arguments as Map<String, dynamic>?;
            return MaterialPageRoute(builder: (_) => SearchScreen(args: args));
          case AppRoutes.settings:
            return MaterialPageRoute(builder: (_) => const SettingsScreen());
          case AppRoutes.about:
            return MaterialPageRoute(builder: (_) => const AboutScreen());
          default:
            return MaterialPageRoute(builder: (_) => const SplashScreen());
        }
      },
    );
  }
}
