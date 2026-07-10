// lib/screens/home/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/quote_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/animated_fab.dart';
import '../../widgets/app_drawer.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/quote_card.dart';
import '../../widgets/shimmer_loading.dart';
import '../../widgets/empty_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> _handleRefresh() async {
    final provider = context.read<QuoteProvider>();
    provider.nextQuote();
    // Simulate network delay for nice pull-to-refresh feel
    await Future.delayed(const Duration(milliseconds: 800));
  }

  void _onBottomNavTap(int index) {
    if (index == 0) return; // Already on Home
    
    switch (index) {
      case 1:
        Navigator.pushReplacementNamed(context, AppRoutes.favourites);
        break;
      case 2:
        Navigator.pushReplacementNamed(context, AppRoutes.categories);
        break;
      case 3:
        Navigator.pushReplacementNamed(context, AppRoutes.settings);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final quoteProvider = context.watch<QuoteProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDark || (themeProvider.themeMode == AppThemeMode.system && MediaQuery.platformBrightnessOf(context) == Brightness.dark);

    return Scaffold(
      drawer: const AppDrawer(currentIndex: 0),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 120.0,
              floating: true,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text(AppStrings.appName),
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: AppColors.appBarGradient,
                  ),
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.search_rounded),
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.search),
                  tooltip: AppStrings.search,
                ),
                IconButton(
                  icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
                  onPressed: () {
                    themeProvider.setThemeMode(isDark ? AppThemeMode.light : AppThemeMode.dark);
                  },
                  tooltip: 'Toggle Theme',
                ),
              ],
            ),
          ];
        },
        body: RefreshIndicator(
          onRefresh: _handleRefresh,
          child: ListView(
            padding: const EdgeInsets.only(top: 20, bottom: 100),
            children: [
              // Daily Quote Banner
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  children: [
                    Icon(Icons.wb_sunny_rounded, color: Colors.orange.shade400, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      AppStrings.quoteOfTheDay,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Quote Card or Loading/Error State
              if (quoteProvider.isLoading)
                const ShimmerLoading(itemCount: 1)
              else if (quoteProvider.hasError)
                EmptyState(
                  title: AppStrings.errorLoading,
                  subtitle: quoteProvider.errorMessage ?? '',
                  icon: Icons.error_outline_rounded,
                  buttonLabel: AppStrings.retry,
                  onButtonTap: () => quoteProvider.init(),
                )
              else if (quoteProvider.currentQuote != null)
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.0, 0.1),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: QuoteCard(
                    key: ValueKey<int>(quoteProvider.currentQuote!.id),
                    quote: quoteProvider.currentQuote!,
                  ),
                )
              else
                const EmptyState(
                  title: 'No Quotes Found',
                  subtitle: 'Try resetting the app or checking your quote database.',
                ),
                
              const SizedBox(height: 30),
              
              // Tip Text
              Center(
                child: Text(
                  AppStrings.shakeForQuote,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: AnimatedFab(
        onPressed: () => quoteProvider.nextQuote(),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 0,
        onTap: _onBottomNavTap,
      ),
    );
  }
}
