// lib/providers/theme_provider.dart
// Manages app theme mode (light / dark / system) and font scale.

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';

enum AppThemeMode { system, light, dark }

class ThemeProvider extends ChangeNotifier {
  ThemeProvider._();
  static final ThemeProvider instance = ThemeProvider._();

  AppThemeMode _themeMode = AppThemeMode.system;
  double _fontScale = FontSizes.medium;
  bool _animationsEnabled = true;

  // ── Getters ────────────────────────────────────────────────────────────────

  AppThemeMode get themeMode => _themeMode;
  double get fontScale => _fontScale;
  bool get animationsEnabled => _animationsEnabled;

  /// Converts internal enum to Flutter's ThemeMode
  ThemeMode get flutterThemeMode {
    switch (_themeMode) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }

  bool get isDark => _themeMode == AppThemeMode.dark;
  bool get isLight => _themeMode == AppThemeMode.light;

  // ── Initialise from SharedPreferences ─────────────────────────────────────

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final modeIndex = prefs.getInt(SPKeys.themeMode) ?? 0;
    _themeMode = AppThemeMode.values[modeIndex.clamp(0, 2)];
    _fontScale = prefs.getDouble(SPKeys.fontSize) ?? FontSizes.medium;
    _animationsEnabled = prefs.getBool(SPKeys.animationsEnabled) ?? true;
    notifyListeners();
  }

  // ── Setters ────────────────────────────────────────────────────────────────

  Future<void> setThemeMode(AppThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(SPKeys.themeMode, mode.index);
  }

  Future<void> setFontScale(double scale) async {
    _fontScale = scale;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(SPKeys.fontSize, scale);
  }

  Future<void> setAnimationsEnabled(bool enabled) async {
    _animationsEnabled = enabled;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(SPKeys.animationsEnabled, enabled);
  }

  Future<void> resetToDefaults() async {
    _themeMode = AppThemeMode.system;
    _fontScale = FontSizes.medium;
    _animationsEnabled = true;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(SPKeys.themeMode);
    await prefs.remove(SPKeys.fontSize);
    await prefs.remove(SPKeys.animationsEnabled);
  }
}
