// lib/services/quote_service.dart
// Loads and queries quotes from the local JSON asset.

import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import '../models/quote_model.dart';

class QuoteService {
  // Singleton
  QuoteService._();
  static final QuoteService instance = QuoteService._();

  List<QuoteModel> _allQuotes = [];
  bool _loaded = false;

  // ── Loading ────────────────────────────────────────────────────────────────

  /// Load quotes from assets/quotes.json (call once at startup).
  Future<void> loadQuotes() async {
    if (_loaded) return;
    final raw = await rootBundle.loadString('assets/quotes.json');
    final List<dynamic> jsonList = json.decode(raw) as List<dynamic>;
    _allQuotes = jsonList
        .map((e) => QuoteModel.fromJson(e as Map<String, dynamic>))
        .toList();
    _loaded = true;
  }

  // ── Accessors ──────────────────────────────────────────────────────────────

  /// All quotes (throws if not loaded yet)
  List<QuoteModel> get allQuotes {
    _assertLoaded();
    return List.unmodifiable(_allQuotes);
  }

  /// All distinct categories present in the data
  List<String> get categories {
    _assertLoaded();
    return _allQuotes.map((q) => q.category).toSet().toList()..sort();
  }

  /// All distinct authors present in the data
  List<String> get authors {
    _assertLoaded();
    return _allQuotes.map((q) => q.author).toSet().toList()..sort();
  }

  // ── Queries ────────────────────────────────────────────────────────────────

  /// Return a random quote, avoiding [lastId] to prevent consecutive repeats.
  QuoteModel randomQuote({int? lastId}) {
    _assertLoaded();
    if (_allQuotes.isEmpty) throw StateError('No quotes available');

    final pool = lastId != null
        ? _allQuotes.where((q) => q.id != lastId).toList()
        : _allQuotes;

    final candidates = pool.isNotEmpty ? pool : _allQuotes;
    return candidates[Random().nextInt(candidates.length)];
  }

  /// Filter quotes by category ('All' returns everything).
  List<QuoteModel> byCategory(String category) {
    _assertLoaded();
    if (category == 'All') return allQuotes;
    return _allQuotes.where((q) => q.category == category).toList();
  }

  /// Filter quotes by a specific author name.
  List<QuoteModel> byAuthor(String author) {
    _assertLoaded();
    return _allQuotes.where((q) => q.author == author).toList();
  }

  /// Full-text search across quote text, author, and category.
  List<QuoteModel> search(String query) {
    _assertLoaded();
    if (query.trim().isEmpty) return allQuotes;
    final q = query.toLowerCase().trim();
    return _allQuotes
        .where(
          (item) =>
              item.quote.toLowerCase().contains(q) ||
              item.author.toLowerCase().contains(q) ||
              item.category.toLowerCase().contains(q),
        )
        .toList();
  }

  /// Get a quote by its ID, returns null if not found.
  QuoteModel? byId(int id) {
    _assertLoaded();
    try {
      return _allQuotes.firstWhere((q) => q.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Number of quotes per author (for the Authors screen).
  Map<String, int> get authorQuoteCount {
    _assertLoaded();
    final map = <String, int>{};
    for (final q in _allQuotes) {
      map[q.author] = (map[q.author] ?? 0) + 1;
    }
    return map;
  }

  // ── Private ────────────────────────────────────────────────────────────────

  void _assertLoaded() {
    if (!_loaded) throw StateError('QuoteService not initialised. Call loadQuotes() first.');
  }
}
