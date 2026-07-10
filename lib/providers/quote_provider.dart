// lib/providers/quote_provider.dart
// Core state for the current quote, filters, search, and history.

import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sensors_plus/sensors_plus.dart';
import '../core/constants/app_constants.dart';
import '../models/quote_model.dart';
import '../services/quote_service.dart';

class QuoteProvider extends ChangeNotifier {
  QuoteProvider._();
  static final QuoteProvider instance = QuoteProvider._();

  // ── State ──────────────────────────────────────────────────────────────────

  QuoteModel? _currentQuote;
  List<QuoteModel> _filteredQuotes = [];
  List<QuoteModel> _recentlyViewed = [];
  List<QuoteModel> _searchResults = [];
  String _selectedCategory = 'All';
  String _selectedAuthor = '';
  String _searchQuery = '';
  int _quoteCounter = 0;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isLiked = false;

  StreamSubscription<AccelerometerEvent>? _accelerometerSub;

  // ── Getters ────────────────────────────────────────────────────────────────

  QuoteModel? get currentQuote => _currentQuote;
  List<QuoteModel> get filteredQuotes => List.unmodifiable(_filteredQuotes);
  List<QuoteModel> get recentlyViewed => List.unmodifiable(_recentlyViewed);
  List<QuoteModel> get searchResults => List.unmodifiable(_searchResults);
  String get selectedCategory => _selectedCategory;
  String get selectedAuthor => _selectedAuthor;
  String get searchQuery => _searchQuery;
  int get quoteCounter => _quoteCounter;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLiked => _isLiked;
  bool get hasError => _errorMessage != null;

  // ── Initialise ─────────────────────────────────────────────────────────────

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    try {
      await QuoteService.instance.loadQuotes();
      await _loadSavedState();
      _filteredQuotes = QuoteService.instance.allQuotes;

      // Try to restore last quote, else pick random
      if (_currentQuote == null) {
        _nextRandom();
      }

      _setupShakeDetection();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ── Quote actions ──────────────────────────────────────────────────────────

  /// Pick the next random quote (avoids consecutive repeats).
  void nextQuote() {
    _isLiked = false;
    _nextRandom();
    _quoteCounter++;
    _persistCounter();
    notifyListeners();
  }

  void _nextRandom() {
    final lastId = _currentQuote?.id;
    _currentQuote = QuoteService.instance.randomQuote(lastId: lastId);
    _addToRecentlyViewed(_currentQuote!);
    _persistLastQuote();
  }

  void toggleLike() {
    _isLiked = !_isLiked;
    notifyListeners();
  }

  // ── Filtering ──────────────────────────────────────────────────────────────

  void filterByCategory(String category) {
    _selectedCategory = category;
    _filteredQuotes = QuoteService.instance.byCategory(category);
    notifyListeners();
  }

  void filterByAuthor(String author) {
    _selectedAuthor = author;
    _filteredQuotes = QuoteService.instance.byAuthor(author);
    notifyListeners();
  }

  void clearFilters() {
    _selectedCategory = 'All';
    _selectedAuthor = '';
    _filteredQuotes = QuoteService.instance.allQuotes;
    notifyListeners();
  }

  // ── Search ─────────────────────────────────────────────────────────────────

  void search(String query) {
    _searchQuery = query;
    _searchResults = QuoteService.instance.search(query);
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    _searchResults = QuoteService.instance.allQuotes;
    notifyListeners();
  }

  // ── Recently Viewed ────────────────────────────────────────────────────────

  void _addToRecentlyViewed(QuoteModel quote) {
    _recentlyViewed.removeWhere((q) => q.id == quote.id);
    _recentlyViewed.insert(0, quote);
    if (_recentlyViewed.length > 20) {
      _recentlyViewed = _recentlyViewed.take(20).toList();
    }
    _persistRecentlyViewed();
  }

  // ── Shake detection ────────────────────────────────────────────────────────

  void _setupShakeDetection() {
    double lastX = 0, lastY = 0, lastZ = 0;
    DateTime lastShake = DateTime.now();
    const threshold = 15.0;
    const cooldown = Duration(milliseconds: 1500);

    try {
      _accelerometerSub = accelerometerEventStream(
        samplingPeriod: SensorInterval.normalInterval,
      ).listen((AccelerometerEvent event) {
        final dx = (event.x - lastX).abs();
        final dy = (event.y - lastY).abs();
        final dz = (event.z - lastZ).abs();
        lastX = event.x;
        lastY = event.y;
        lastZ = event.z;

        if ((dx + dy + dz) > threshold) {
          final now = DateTime.now();
          if (now.difference(lastShake) > cooldown) {
            lastShake = now;
            nextQuote();
          }
        }
      });
    } catch (_) {
      // Sensor not available — gracefully ignore
    }
  }

  // ── Random quote from a specific set ──────────────────────────────────────

  QuoteModel? randomFromFiltered() {
    if (_filteredQuotes.isEmpty) return null;
    return _filteredQuotes[Random().nextInt(_filteredQuotes.length)];
  }

  // ── Persistence ────────────────────────────────────────────────────────────

  Future<void> _loadSavedState() async {
    final prefs = await SharedPreferences.getInstance();
    _quoteCounter = prefs.getInt(SPKeys.quoteCounter) ?? 0;

    final lastId = prefs.getInt(SPKeys.lastQuoteId);
    if (lastId != null) {
      _currentQuote = QuoteService.instance.byId(lastId);
    }

    final recentIds = prefs.getStringList(SPKeys.recentlyViewed) ?? [];
    _recentlyViewed = recentIds
        .map((id) => QuoteService.instance.byId(int.tryParse(id) ?? -1))
        .whereType<QuoteModel>()
        .toList();
  }

  Future<void> _persistLastQuote() async {
    if (_currentQuote == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(SPKeys.lastQuoteId, _currentQuote!.id);
  }

  Future<void> _persistCounter() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(SPKeys.quoteCounter, _quoteCounter);
  }

  Future<void> _persistRecentlyViewed() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      SPKeys.recentlyViewed,
      _recentlyViewed.map((q) => q.id.toString()).toList(),
    );
  }

  Future<void> resetAll() async {
    _quoteCounter = 0;
    _recentlyViewed.clear();
    _currentQuote = null;
    _nextRandom();
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(SPKeys.quoteCounter);
    await prefs.remove(SPKeys.lastQuoteId);
    await prefs.remove(SPKeys.recentlyViewed);
  }

  @override
  void dispose() {
    _accelerometerSub?.cancel();
    super.dispose();
  }
}
