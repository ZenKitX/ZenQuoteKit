import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_quote_kit/zen_quote_kit.dart';

void main() {
  group('ZenQuoteService', () {
    late ZenQuoteService service;

    setUp(() {
      service = ZenQuoteService();
    });

    test('should return a quote for valid context', () {
      final quote = service.getQuote(ZenContext.general);
      expect(quote, isNotNull);
      expect(quote!.context, ZenContext.general);
    });

    test('should return quote with matching trigger', () {
      final quote = service.getQuote(ZenContext.calculation, trigger: '1');
      expect(quote, isNotNull);
      expect(quote!.trigger, '1');
    });

    test('should fall back to context-only match when trigger not found', () {
      final quote = service.getQuote(
        ZenContext.calculation,
        trigger: 'nonexistent',
      );
      expect(quote, isNotNull);
      expect(quote!.context, ZenContext.calculation);
    });

    test('should return general quote when context has no matches', () {
      final emptyService = ZenQuoteService(
        quotes: [const ZenQuote(text: 'Test', context: ZenContext.general)],
      );

      final quote = emptyService.getQuote(ZenContext.calculation);
      expect(quote, isNotNull);
      expect(quote!.context, ZenContext.general);
    });

    test('should return random quote', () {
      final quote = service.getRandomQuote();
      expect(quote, isNotNull);
    });

    test('should return null for empty quote list', () {
      final emptyService = ZenQuoteService(quotes: []);
      expect(emptyService.getRandomQuote(), isNull);
      expect(emptyService.getQuote(ZenContext.general), isNull);
    });

    test('shouldShowQuote should respect probability', () {
      final deterministicRandom = _DeterministicRandom([0.2, 0.5, 0.8]);
      final testService = ZenQuoteService(random: deterministicRandom);

      expect(
        testService.shouldShowQuote(probability: 0.3),
        isTrue,
      ); // 0.2 < 0.3
      expect(
        testService.shouldShowQuote(probability: 0.3),
        isFalse,
      ); // 0.5 > 0.3
      expect(
        testService.shouldShowQuote(probability: 0.9),
        isTrue,
      ); // 0.8 < 0.9
    });

    test('should get all quotes for context', () {
      final quotes = service.getQuotesForContext(ZenContext.general);
      expect(quotes, isNotEmpty);
      expect(quotes.every((q) => q.context == ZenContext.general), isTrue);
    });

    test('should return correct quote count', () {
      expect(service.quoteCount, greaterThan(0));

      final customService = ZenQuoteService(
        quotes: [
          const ZenQuote(text: 'Test 1', context: ZenContext.general),
          const ZenQuote(text: 'Test 2', context: ZenContext.general),
        ],
      );
      expect(customService.quoteCount, 2);
    });

    test('should handle custom quotes', () {
      final customQuotes = [
        const ZenQuote(text: 'Custom quote', context: ZenContext.general),
      ];
      final customService = ZenQuoteService(quotes: customQuotes);

      final quote = customService.getQuote(ZenContext.general);
      expect(quote, isNotNull);
      expect(quote!.text, 'Custom quote');
    });
  });

  group('ZenQuote', () {
    test('should create quote with required fields', () {
      const quote = ZenQuote(text: 'Test quote', context: ZenContext.general);

      expect(quote.text, 'Test quote');
      expect(quote.context, ZenContext.general);
      expect(quote.trigger, isNull);
      expect(quote.author, isNull);
    });

    test('should create quote with all fields', () {
      const quote = ZenQuote(
        text: 'Test quote',
        context: ZenContext.general,
        trigger: '1',
        author: 'Test Author',
      );

      expect(quote.text, 'Test quote');
      expect(quote.context, ZenContext.general);
      expect(quote.trigger, '1');
      expect(quote.author, 'Test Author');
    });

    test('should implement equality correctly', () {
      const quote1 = ZenQuote(text: 'Test', context: ZenContext.general);
      const quote2 = ZenQuote(text: 'Test', context: ZenContext.general);
      const quote3 = ZenQuote(text: 'Different', context: ZenContext.general);

      expect(quote1, equals(quote2));
      expect(quote1, isNot(equals(quote3)));
    });

    test('should have consistent hashCode', () {
      const quote1 = ZenQuote(text: 'Test', context: ZenContext.general);
      const quote2 = ZenQuote(text: 'Test', context: ZenContext.general);

      expect(quote1.hashCode, equals(quote2.hashCode));
    });

    test('should have meaningful toString', () {
      const quote = ZenQuote(
        text: 'Test',
        context: ZenContext.general,
        trigger: '1',
      );

      final str = quote.toString();
      expect(str, contains('Test'));
      expect(str, contains('general'));
      expect(str, contains('1'));
    });
  });
}

/// Deterministic random for testing
class _DeterministicRandom implements Random {
  _DeterministicRandom(this._values);
  final List<double> _values;
  int _index = 0;

  @override
  double nextDouble() {
    final value = _values[_index % _values.length];
    _index++;
    return value;
  }

  @override
  int nextInt(int max) => 0;

  @override
  bool nextBool() => true;
}
