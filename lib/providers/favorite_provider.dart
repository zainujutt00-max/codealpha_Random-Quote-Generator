// lib/providers/favorite_provider.dart
// Manages the user's list of favourite quote IDs using SharedPreferences.

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';
import '../models/quote_model.dart';
import '../services/quote_service.dart';

class FavoriteProvider extends ChangeNotifier {
  FavoriteProvider._();
  static final FavoriteProvider instance = FavoriteProvider._();

  final Set<int> _favoriteIds = {};

  // ── Getters ────────────────────────────────────────────────────────────────

  Set<int> get favoriteIds => Set.unmodifiable(_favoriteIds);

  int get count => _favoriteIds.length;

  bool isFavorite(int id) => _favoriteIds.contains(id);

  /// Returns full QuoteModel list for favourite IDs
  List<QuoteModel> get favorites {
    return _favoriteIds
        .map((id) => QuoteService.instance.byId(id))
        .whereType<QuoteModel>()
        .toList();
  }

  // ── Initialise ─────────────────────────────────────────────────────────────

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(SPKeys.favoriteIds) ?? [];
    _favoriteIds
      ..clear()
      ..addAll(stored.map(int.parse));
    notifyListeners();
  }

  // ── Actions ────────────────────────────────────────────────────────────────

  Future<void> toggleFavorite(int id) async {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
    await _persist();
  }

  Future<void> addFavorite(int id) async {
    if (!_favoriteIds.contains(id)) {
      _favoriteIds.add(id);
      notifyListeners();
      await _persist();
    }
  }

  Future<void> removeFavorite(int id) async {
    if (_favoriteIds.remove(id)) {
      notifyListeners();
      await _persist();
    }
  }

  Future<void> clearAll() async {
    _favoriteIds.clear();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(SPKeys.favoriteIds);
  }

  // ── Private ────────────────────────────────────────────────────────────────

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      SPKeys.favoriteIds,
      _favoriteIds.map((id) => id.toString()).toList(),
    );
  }
}
