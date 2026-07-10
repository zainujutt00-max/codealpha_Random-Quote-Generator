// lib/screens/about/about_screen.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.about),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppColors.appBarGradient),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              color: cs.surfaceContainerHighest.withValues(alpha: 0.3),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: cs.primary.withValues(alpha: 0.1),
                      border: Border.all(color: cs.primary.withValues(alpha: 0.2)),
                    ),
                    child: Icon(Icons.format_quote_rounded, size: 64, color: cs.primary),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppStrings.appName,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Version ${AppMeta.version}',
                    style: TextStyle(color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            
            // List Items
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.person_outline_rounded),
              title: const Text(AppStrings.developer),
              subtitle: const Text(AppMeta.developerName),
            ),
            ListTile(
              leading: const Icon(Icons.email_outlined),
              title: const Text('Email'),
              subtitle: const Text(AppMeta.developerEmail),
              onTap: () => _launchUrl('mailto:${AppMeta.developerEmail}'),
            ),
            ListTile(
              leading: const Icon(Icons.code_rounded),
              title: const Text('GitHub'),
              subtitle: const Text(AppMeta.githubUrl),
              onTap: () => _launchUrl(AppMeta.githubUrl),
            ),
            ListTile(
              leading: const Icon(Icons.work_outline_rounded),
              title: const Text('LinkedIn'),
              subtitle: const Text(AppMeta.linkedinUrl),
              onTap: () => _launchUrl(AppMeta.linkedinUrl),
            ),
            
            const Divider(height: 32),
            
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: const Text(AppStrings.privacyPolicy),
              onTap: () => _launchUrl(AppMeta.privacyPolicyUrl),
            ),
            ListTile(
              leading: const Icon(Icons.description_outlined),
              title: const Text(AppStrings.termsOfService),
              onTap: () => _launchUrl(AppMeta.termsUrl),
            ),
            
            const SizedBox(height: 40),
            Text(
              AppStrings.madeWithFlutter,
              style: TextStyle(
                color: cs.onSurfaceVariant,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
