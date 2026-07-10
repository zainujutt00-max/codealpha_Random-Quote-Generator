// lib/widgets/app_drawer.dart
// Animated side-drawer with gradient header and all navigation items.

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_constants.dart';
import '../core/routes/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../providers/favorite_provider.dart';
import '../providers/quote_provider.dart';

// Re-export AppMeta from constants
export '../core/constants/app_constants.dart' show AppMeta;

class AppDrawer extends StatelessWidget {
  final int currentIndex;
  const AppDrawer({super.key, this.currentIndex = 0});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = context.watch<FavoriteProvider>();
    final quoteProvider = context.watch<QuoteProvider>();

    return Drawer(
      child: Column(
        children: [
          // ── Gradient Header ──────────────────────────────────────────────
          _DrawerHeader(
            favCount: favoriteProvider.count,
            quoteCount: quoteProvider.quoteCounter,
          ),

          // ── Nav Items ────────────────────────────────────────────────────
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _DrawerItem(index: 0, icon: Icons.home_rounded, label: 'Home', route: AppRoutes.home, currentIndex: currentIndex, delay: 0),
                _DrawerItem(index: 1, icon: Icons.favorite_rounded, label: 'Favourites', route: AppRoutes.favourites, currentIndex: currentIndex, delay: 50, badge: favoriteProvider.count > 0 ? '${favoriteProvider.count}' : null),
                _DrawerItem(index: 2, icon: Icons.grid_view_rounded, label: 'Categories', route: AppRoutes.categories, currentIndex: currentIndex, delay: 100),
                _DrawerItem(index: 3, icon: Icons.people_rounded, label: 'Authors', route: AppRoutes.authors, currentIndex: currentIndex, delay: 150),
                _DrawerItem(index: 4, icon: Icons.search_rounded, label: 'Search', route: AppRoutes.search, currentIndex: currentIndex, delay: 200),
                const Divider(height: 24, indent: 20, endIndent: 20),
                _DrawerItem(index: 5, icon: Icons.settings_rounded, label: 'Settings', route: AppRoutes.settings, currentIndex: currentIndex, delay: 250),
                _DrawerItem(index: 6, icon: Icons.info_rounded, label: 'About', route: AppRoutes.about, currentIndex: currentIndex, delay: 300),
                const Divider(height: 24, indent: 20, endIndent: 20),
                _ExitTile(),
              ],
            ),
          ),

          // ── Footer ──────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'v${AppMeta.version} • Made with ❤️',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerHeader extends StatelessWidget {
  final int favCount;
  final int quoteCount;
  const _DrawerHeader({required this.favCount, required this.quoteCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 24,
        bottom: 24,
        left: 24,
        right: 24,
      ),
      decoration: const BoxDecoration(
        gradient: AppColors.appBarGradient,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo circle
          FadeInDown(
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.2),
                border: Border.all(color: Colors.white.withValues(alpha: 0.4), width: 2),
              ),
              child: const Icon(Icons.format_quote_rounded, color: Colors.white, size: 32),
            ),
          ),
          const SizedBox(height: 14),
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: const Text(
              'QuoteVerse',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 4),
          FadeInLeft(
            delay: const Duration(milliseconds: 150),
            child: Text(
              'Words That Inspire',
              style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13),
            ),
          ),
          const SizedBox(height: 16),
          // Stats row
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: Row(
              children: [
                _StatPill(label: '$favCount Favs', icon: Icons.favorite),
                const SizedBox(width: 10),
                _StatPill(label: '$quoteCount Viewed', icon: Icons.visibility_rounded),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String label;
  final IconData icon;
  const _StatPill({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.white),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final int index;
  final IconData icon;
  final String label;
  final String route;
  final int currentIndex;
  final int delay;
  final String? badge;

  const _DrawerItem({
    required this.index,
    required this.icon,
    required this.label,
    required this.route,
    required this.currentIndex,
    required this.delay,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = index == currentIndex;
    final cs = Theme.of(context).colorScheme;

    return FadeInLeft(
      delay: Duration(milliseconds: delay),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: isSelected ? cs.primary.withValues(alpha: 0.12) : Colors.transparent,
        ),
        child: ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          leading: Icon(
            icon,
            color: isSelected ? cs.primary : cs.onSurfaceVariant,
            size: 22,
          ),
          title: Text(
            label,
            style: TextStyle(
              color: isSelected ? cs.primary : cs.onSurface,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              fontSize: 15,
            ),
          ),
          trailing: badge != null
              ? Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: cs.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(badge!, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                )
              : null,
          onTap: () {
            Navigator.pop(context);
            if (ModalRoute.of(context)?.settings.name != route) {
              Navigator.pushNamed(context, route);
            }
          },
        ),
      ),
    );
  }
}

class _ExitTile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        leading: const Icon(Icons.exit_to_app_rounded, color: Colors.redAccent, size: 22),
        title: const Text(
          'Exit App',
          style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600, fontSize: 15),
        ),
        onTap: () {
          Navigator.pop(context);
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              title: const Text('Exit App'),
              content: const Text('Are you sure you want to exit?'),
              actions: [
                TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                FilledButton(
                  onPressed: () => SystemNavigator.pop(),
                  style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
                  child: const Text('Exit'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
