// ignore_for_file: avoid_print, avoid_relative_lib_imports

/// Benchmark tests for ZenQuoteKit.
///
/// Run with: dart run benchmark/zen_quote_benchmark.dart
library;

import '../lib/zen_quote_kit.dart';

void main() {
  print('=== ZenQuoteKit Performance Benchmark ===\n');

  // Warm up
  print('Warming up...');
  final warmupService = ZenQuoteService();
  for (int i = 0; i < 100; i++) {
    warmupService.getQuote(ZenContext.general);
  }
  print('Warm up complete.\n');

  // Run benchmarks
  benchmarkGetQuote();
  benchmarkGetQuoteWithTrigger();
  benchmarkGetRandomQuote();
  benchmarkContextFiltering();
  benchmarkMultiLanguage();

  print('\n=== Benchmark Complete ===');
}

void benchmarkGetQuote() {
  print('--- Get Quote Benchmark ---');

  final service = ZenQuoteService();
  final contexts = [
    ZenContext.general,
    ZenContext.calculation,
    ZenContext.equals,
    ZenContext.clear,
    ZenContext.error,
    ZenContext.zero,
  ];

  for (final context in contexts) {
    final stopwatch = Stopwatch()..start();
    const iterations = 10000;

    for (int i = 0; i < iterations; i++) {
      service.getQuote(context);
    }

    stopwatch.stop();
    final avgTime = stopwatch.elapsedMicroseconds / iterations;
    print(
      '  Get quote ($context): ${avgTime.toStringAsFixed(2)} μs/op ($iterations ops)',
    );
  }
  print('');
}

void benchmarkGetQuoteWithTrigger() {
  print('--- Get Quote with Trigger Benchmark ---');

  final service = ZenQuoteService();
  final triggers = ['0', '1', '42', '100', '1000', 'nonexistent'];

  for (final trigger in triggers) {
    final stopwatch = Stopwatch()..start();
    const iterations = 10000;

    for (int i = 0; i < iterations; i++) {
      service.getQuote(ZenContext.calculation, trigger: trigger);
    }

    stopwatch.stop();
    final avgTime = stopwatch.elapsedMicroseconds / iterations;
    print(
      '  Get quote with trigger "$trigger": ${avgTime.toStringAsFixed(2)} μs/op ($iterations ops)',
    );
  }
  print('');
}

void benchmarkGetRandomQuote() {
  print('--- Get Random Quote Benchmark ---');

  final service = ZenQuoteService();

  final stopwatch = Stopwatch()..start();
  const iterations = 10000;

  for (int i = 0; i < iterations; i++) {
    service.getRandomQuote();
  }

  stopwatch.stop();
  final avgTime = stopwatch.elapsedMicroseconds / iterations;
  print(
    '  Get random quote: ${avgTime.toStringAsFixed(2)} μs/op ($iterations ops)',
  );
  print('');
}

void benchmarkContextFiltering() {
  print('--- Context Filtering Benchmark ---');

  final service = ZenQuoteService();

  final stopwatch = Stopwatch()..start();
  const iterations = 10000;

  for (int i = 0; i < iterations; i++) {
    service.getQuotesForContext(ZenContext.calculation);
  }

  stopwatch.stop();
  final avgTime = stopwatch.elapsedMicroseconds / iterations;
  print(
    '  Get quotes for context: ${avgTime.toStringAsFixed(2)} μs/op ($iterations ops)',
  );
  print('');
}

void benchmarkMultiLanguage() {
  print('--- Multi-language Benchmark ---');

  final languages = ['zh', 'en', 'ja'];

  for (final lang in languages) {
    final service = ZenQuoteService(language: lang);

    final stopwatch = Stopwatch()..start();
    const iterations = 10000;

    for (int i = 0; i < iterations; i++) {
      service.getQuote(ZenContext.general);
    }

    stopwatch.stop();
    final avgTime = stopwatch.elapsedMicroseconds / iterations;
    print(
      '  Get quote ($lang): ${avgTime.toStringAsFixed(2)} μs/op ($iterations ops)',
    );
  }
  print('');
}
