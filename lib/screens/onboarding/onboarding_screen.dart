// lib/screens/onboarding/onboarding_screen.dart
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/routes/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingPageData> _pages = [
    _OnboardingPageData(
      title: AppStrings.onboard1Title,
      subtitle: AppStrings.onboard1Subtitle,
      icon: Icons.auto_awesome_rounded,
      color: const Color(0xFF6C63FF),
    ),
    _OnboardingPageData(
      title: AppStrings.onboard2Title,
      subtitle: AppStrings.onboard2Subtitle,
      icon: Icons.explore_rounded,
      color: const Color(0xFF43C59E),
    ),
    _OnboardingPageData(
      title: AppStrings.onboard3Title,
      subtitle: AppStrings.onboard3Subtitle,
      icon: Icons.favorite_rounded,
      color: const Color(0xFFFF6584),
    ),
  ];

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(SPKeys.isFirstLaunch, false);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemBuilder: (context, index) {
              return _OnboardingPage(data: _pages[index], index: index);
            },
          ),
          
          // Navigation controls
          Positioned(
            bottom: 48,
            left: 24,
            right: 24,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Dots
                Row(
                  children: List.generate(
                    _pages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(right: 8),
                      height: 8,
                      width: _currentPage == index ? 24 : 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index 
                            ? _pages[_currentPage].color 
                            : Colors.grey.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                
                // Next / Get Started Button
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _currentPage == _pages.length - 1
                      ? FilledButton(
                          key: const ValueKey('start'),
                          onPressed: _completeOnboarding,
                          style: FilledButton.styleFrom(
                            backgroundColor: _pages[_currentPage].color,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          ),
                          child: const Text(AppStrings.getStarted),
                        )
                      : TextButton(
                          key: const ValueKey('next'),
                          onPressed: () {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: const Text(AppStrings.next),
                        ),
                ),
              ],
            ),
          ),
          
          // Skip button
          if (_currentPage < _pages.length - 1)
            Positioned(
              top: MediaQuery.of(context).padding.top + 16,
              right: 16,
              child: TextButton(
                onPressed: _completeOnboarding,
                child: const Text(AppStrings.skip),
              ),
            ),
        ],
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final _OnboardingPageData data;
  final int index;

  const _OnboardingPage({required this.data, required this.index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FadeInDown(
            key: ValueKey('icon_$index'),
            child: Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: data.color.withValues(alpha: 0.1),
              ),
              child: Icon(
                data.icon,
                size: 100,
                color: data.color,
              ),
            ),
          ),
          const SizedBox(height: 60),
          FadeInUp(
            key: ValueKey('title_$index'),
            delay: const Duration(milliseconds: 200),
            child: Text(
              data.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20),
          FadeInUp(
            key: ValueKey('subtitle_$index'),
            delay: const Duration(milliseconds: 400),
            child: Text(
              data.subtitle,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _OnboardingPageData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  _OnboardingPageData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}
