// lib/core/utils/extensions.dart
// Dart extension methods for cleaner code throughout the app.

import 'package:flutter/material.dart';

extension StringExtensions on String {
  /// Capitalise first letter of each word
  String get titleCase {
    return split(' ')
        .map((word) => word.isNotEmpty
            ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
            : word)
        .join(' ');
  }

  /// Check if this string matches a search query (case-insensitive)
  bool matchesQuery(String query) {
    return toLowerCase().contains(query.toLowerCase().trim());
  }

  /// Word count
  int get wordCount => trim().isEmpty ? 0 : trim().split(RegExp(r'\s+')).length;

  /// Length label
  String get lengthLabel {
    final wc = wordCount;
    if (wc <= 10) return 'Short';
    if (wc <= 25) return 'Medium';
    return 'Long';
  }
}

extension ListExtensions<T> on List<T> {
  /// Safe element at index (returns null if out of bounds)
  T? safeGet(int index) {
    if (index < 0 || index >= length) return null;
    return this[index];
  }
}

extension ContextExtensions on BuildContext {
  /// Quick access to theme
  ThemeData get theme => Theme.of(this);

  /// Quick access to colour scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Quick access to text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Check dark mode
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  /// Screen size
  Size get screenSize => MediaQuery.of(this).size;

  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
}

extension ColorExtensions on Color {
  Color withLightness(double lightness) {
    final hsl = HSLColor.fromColor(this);
    return hsl.withLightness(lightness.clamp(0.0, 1.0)).toColor();
  }
}
