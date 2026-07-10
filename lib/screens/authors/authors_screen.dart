// lib/screens/authors/authors_screen.dart
import 'package:flutter/material.dart';
import '../../core/constants/app_strings.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../services/quote_service.dart';
import '../../widgets/app_drawer.dart';
import '../../widgets/author_card.dart';

class AuthorsScreen extends StatelessWidget {
  const AuthorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authorCounts = QuoteService.instance.authorQuoteCount;
    // Sort by count descending, then alphabetical
    final authorList = authorCounts.entries.toList()
      ..sort((a, b) {
        final cmp = b.value.compareTo(a.value);
        if (cmp != 0) return cmp;
        return a.key.compareTo(b.key);
      });

    return Scaffold(
      drawer: const AppDrawer(currentIndex: -1),
      appBar: AppBar(
        title: const Text(AppStrings.authors),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.appBarGradient,
          ),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: authorList.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final author = authorList[index].key;
          final count = authorList[index].value;
          
          return AuthorCard(
            index: index,
            author: author,
            quoteCount: count,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.search, arguments: {'author': author});
            },
          );
        },
      ),
    );
  }
}
