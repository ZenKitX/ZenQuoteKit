import 'dart:math';
import '../models/zen_quote.dart';
import '../models/zen_context.dart';
import '../data/quotes_chinese.dart';
import '../data/quotes_english.dart';
import '../data/quotes_japanese.dart';

/// Service for managing and retrieving zen quotes
class ZenQuoteService {
  /// Create a ZenQuoteService with custom quotes
  ///
  /// If [quotes] is not provided, uses the default collection based on [language].
  /// Supported languages: 'zh' (Chinese), 'en' (English), 'ja' (Japanese)
  ZenQuoteService({
    List<ZenQuote>? quotes,
    Random? random,
    String language = 'zh',
  }) : _quotes = quotes ?? _getDefaultQuotes(language),
       _random = random ?? Random();
  final Random _random;
  final List<ZenQuote> _quotes;

  /// Get default quotes for a language
  static List<ZenQuote> _getDefaultQuotes(String language) {
    switch (language.toLowerCase()) {
      case 'en':
      case 'english':
        return englishQuotes;
      case 'ja':
      case 'japanese':
      case 'jp':
        return japaneseQuotes;
      case 'zh':
      case 'chinese':
      case 'cn':
      default:
        return chineseQuotes;
    }
  }

  /// Get a quote for a specific context
  ///
  /// If [trigger] is provided, will try to find a quote matching both
  /// context and trigger. Falls back to context-only match if no
  /// trigger match is found.
  ZenQuote? getQuote(ZenContext context, {String? trigger}) {
    // Try to match both context and trigger
    if (trigger != null) {
      final matchedQuotes = _quotes
          .where((q) => q.context == context && q.trigger == trigger)
          .toList();

      if (matchedQuotes.isNotEmpty) {
        return matchedQuotes[_random.nextInt(matchedQuotes.length)];
      }
    }

    // Fall back to context-only match
    final contextQuotes = _quotes.where((q) => q.context == context).toList();

    if (contextQuotes.isEmpty) {
      // If no context match, return a general quote
      final generalQuotes = _quotes
          .where((q) => q.context == ZenContext.general)
          .toList();
      if (generalQuotes.isEmpty) return null;
      return generalQuotes[_random.nextInt(generalQuotes.length)];
    }

    return contextQuotes[_random.nextInt(contextQuotes.length)];
  }

  /// Get a random quote from any context
  ZenQuote? getRandomQuote() {
    if (_quotes.isEmpty) return null;
    return _quotes[_random.nextInt(_quotes.length)];
  }

  /// Check if a quote should be shown based on probability
  ///
  /// [probability] should be between 0.0 and 1.0
  bool shouldShowQuote({double probability = 0.3}) {
    return _random.nextDouble() < probability;
  }

  /// Get all quotes for a specific context
  List<ZenQuote> getQuotesForContext(ZenContext context) {
    return _quotes.where((q) => q.context == context).toList();
  }

  /// Get total number of quotes
  int get quoteCount => _quotes.length;

  /// Get all available quotes
  List<ZenQuote> get allQuotes => List.unmodifiable(_quotes);
}
