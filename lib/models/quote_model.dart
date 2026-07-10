// lib/models/quote_model.dart
// Immutable data model for a single quote.

class QuoteModel {
  final int id;
  final String quote;
  final String author;
  final String category;

  const QuoteModel({
    required this.id,
    required this.quote,
    required this.author,
    required this.category,
  });

  // ── Serialisation ──────────────────────────────────────────────────────────

  factory QuoteModel.fromJson(Map<String, dynamic> json) {
    return QuoteModel(
      id: (json['id'] as num).toInt(),
      quote: json['quote'] as String,
      author: json['author'] as String,
      category: json['category'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'quote': quote,
    'author': author,
    'category': category,
  };

  // ── Derived properties ─────────────────────────────────────────────────────

  /// Number of words in the quote
  int get wordCount => quote.split(RegExp(r'\s+')).length;

  /// Human-readable length label
  String get lengthLabel {
    if (wordCount <= 10) return 'Short';
    if (wordCount <= 25) return 'Medium';
    return 'Long';
  }

  /// Formatted for sharing
  String get shareText => '"$quote"\n\n— $author\n\nShared via QuoteVerse';

  // ── Utility ────────────────────────────────────────────────────────────────

  QuoteModel copyWith({
    int? id,
    String? quote,
    String? author,
    String? category,
  }) {
    return QuoteModel(
      id: id ?? this.id,
      quote: quote ?? this.quote,
      author: author ?? this.author,
      category: category ?? this.category,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is QuoteModel && other.id == id);

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() =>
      'QuoteModel(id: $id, author: $author, category: $category)';
}
