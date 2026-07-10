// lib/core/theme/app_colors.dart
// Centralised colour palette for light + dark themes.

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Brand ──────────────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF4F46E5);
  static const Color secondary = Color(0xFFFF6584);
  static const Color accent = Color(0xFF43C59E);

  // ── Backgrounds ────────────────────────────────────────────────────────────
  static const Color backgroundLight = Color(0xFFF5F5FF);
  static const Color backgroundDark = Color(0xFF0F0E17);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1A1A2E);
  static const Color cardDark = Color(0xFF16213E);

  // ── Text ───────────────────────────────────────────────────────────────────
  static const Color textPrimaryLight = Color(0xFF1A1A2E);
  static const Color textSecondaryLight = Color(0xFF6B7280);
  static const Color textPrimaryDark = Color(0xFFF1F0FF);
  static const Color textSecondaryDark = Color(0xFF9CA3AF);

  // ── Status ─────────────────────────────────────────────────────────────────
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // ── Category gradients (index matches AppCategories.withoutAll) ────────────
  static const List<List<Color>> categoryGradients = [
    [Color(0xFF667EEA), Color(0xFF764BA2)], // Motivation
    [Color(0xFF11998E), Color(0xFF38EF7D)], // Success
    [Color(0xFFFC5C7D), Color(0xFF6A3093)], // Life
    [Color(0xFF4776E6), Color(0xFF8E54E9)], // Education
    [Color(0xFFFF6B6B), Color(0xFFFF8E53)], // Love
    [Color(0xFF43C6AC), Color(0xFF191654)], // Friendship
    [Color(0xFF0F2027), Color(0xFF2C5364)], // Business
    [Color(0xFF373B44), Color(0xFF4286F4)], // Technology
    [Color(0xFFFDB99B), Color(0xFFCF8BF3)], // Happiness
  ];

  // ── Gradient for home card background ─────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C63FF), Color(0xFF4F46E5)],
  );

  static const LinearGradient darkCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
  );

  static const LinearGradient appBarGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C63FF), Color(0xFF8B5CF6)],
  );
}
