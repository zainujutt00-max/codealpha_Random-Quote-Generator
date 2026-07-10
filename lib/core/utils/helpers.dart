// lib/core/utils/helpers.dart
// Utility functions used across the app.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

class AppHelpers {
  AppHelpers._();

  /// Copy text to system clipboard
  static Future<void> copyToClipboard(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }

  /// Share a quote via the system share sheet
  static Future<void> shareQuote(String quote, String author) async {
    final text = '"$quote"\n\n— $author\n\nShared via QuoteVerse';
    await Share.share(text, subject: 'Inspiring Quote');
  }

  /// Truncate a long string with ellipsis
  static String truncate(String text, {int maxLength = 100}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}…';
  }

  /// Get initials from an author's name
  static String getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[parts.length - 1][0]}'.toUpperCase();
  }

  /// Format a number with K/M suffix
  static String formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }

  /// Get category colour index from category name
  static int categoryIndex(String category) {
    const categories = [
      'Motivation', 'Success', 'Life', 'Education',
      'Love', 'Friendship', 'Business', 'Technology', 'Happiness',
    ];
    final idx = categories.indexOf(category);
    return idx < 0 ? 0 : idx;
  }

  /// Show status bar with custom colour
  static void setStatusBar({bool dark = true}) {
    SystemChrome.setSystemUIOverlayStyle(
      dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
    );
  }
}
