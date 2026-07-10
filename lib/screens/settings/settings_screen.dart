// lib/screens/settings/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_constants.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/theme_provider.dart';
import '../../providers/quote_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../widgets/app_drawer.dart';
import '../../widgets/bottom_nav_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _onBottomNavTap(BuildContext context, int index) {
    if (index == 3) return;
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, AppRoutes.home);
        break;
      case 1:
        Navigator.pushReplacementNamed(context, AppRoutes.favourites);
        break;
      case 2:
        Navigator.pushReplacementNamed(context, AppRoutes.categories);
        break;
    }
  }

  void _showResetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(AppStrings.resetApp),
        content: const Text(AppStrings.resetConfirm),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await context.read<ThemeProvider>().resetToDefaults();
              await context.read<FavoriteProvider>().clearAll();
              await context.read<QuoteProvider>().resetAll();
              
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text(AppStrings.appReset)),
                );
              }
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text(AppStrings.reset),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      drawer: const AppDrawer(currentIndex: 3),
      appBar: AppBar(
        title: const Text(AppStrings.settings),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppColors.appBarGradient),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          // Theme Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Text(
              AppStrings.appearance,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: cs.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          RadioListTile<AppThemeMode>(
            title: const Text(AppStrings.systemDefault),
            value: AppThemeMode.system,
            groupValue: themeProvider.themeMode,
            onChanged: (val) => val != null ? themeProvider.setThemeMode(val) : null,
            activeColor: cs.primary,
          ),
          RadioListTile<AppThemeMode>(
            title: const Text(AppStrings.lightMode),
            value: AppThemeMode.light,
            groupValue: themeProvider.themeMode,
            onChanged: (val) => val != null ? themeProvider.setThemeMode(val) : null,
            activeColor: cs.primary,
          ),
          RadioListTile<AppThemeMode>(
            title: const Text(AppStrings.darkMode),
            value: AppThemeMode.dark,
            groupValue: themeProvider.themeMode,
            onChanged: (val) => val != null ? themeProvider.setThemeMode(val) : null,
            activeColor: cs.primary,
          ),
          
          const Divider(height: 32),
          
          // Typography Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Text(
              AppStrings.fontSize,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: cs.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Slider(
            value: themeProvider.fontScale,
            min: FontSizes.small,
            max: FontSizes.extraLarge,
            divisions: 3,
            activeColor: cs.primary,
            label: _getFontLabel(themeProvider.fontScale),
            onChanged: (val) => themeProvider.setFontScale(val),
          ),
          
          const Divider(height: 32),
          

          // Danger Zone
          ListTile(
            leading: const Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
            title: const Text(
              AppStrings.resetApp,
              style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600),
            ),
            onTap: () => _showResetDialog(context),
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 3,
        onTap: (index) => _onBottomNavTap(context, index),
      ),
    );
  }

  String _getFontLabel(double scale) {
    if (scale == FontSizes.small) return 'Small';
    if (scale == FontSizes.medium) return 'Medium';
    if (scale == FontSizes.large) return 'Large';
    return 'Extra Large';
  }
}
