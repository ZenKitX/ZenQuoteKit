import 'package:flutter/material.dart';
import 'package:zen_quote_kit/zen_quote_kit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZenQuoteKit Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ExamplePage(),
    );
  }
}

class ExamplePage extends StatefulWidget {
  const ExamplePage({super.key});

  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<ExamplePage> {
  ZenQuoteService _service = ZenQuoteService(language: 'zh');
  ZenQuote? _currentQuote;
  String _currentLanguage = 'zh';

  void _showQuote(ZenContext context, {String? trigger}) {
    final quote = _service.getQuote(context, trigger: trigger);
    if (quote != null) {
      setState(() {
        _currentQuote = quote;
      });
    }
  }

  void _showRandomQuote() {
    final quote = _service.getRandomQuote();
    if (quote != null) {
      setState(() {
        _currentQuote = quote;
      });
    }
  }

  void _changeLanguage(String language) {
    setState(() {
      _currentLanguage = language;
      _service = ZenQuoteService(language: language);
      _currentQuote = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ZenQuoteOverlay(
      quote: _currentQuote,
      onDismiss: () {
        setState(() {
          _currentQuote = null;
        });
      },
      position: ZenQuotePosition.top,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('ZenQuoteKit Example'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          actions: [
            PopupMenuButton<String>(
              icon: const Icon(Icons.language),
              onSelected: _changeLanguage,
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'zh', child: Text('中文 (Chinese)')),
                const PopupMenuItem(value: 'en', child: Text('English')),
                const PopupMenuItem(value: 'ja', child: Text('日本語 (Japanese)')),
              ],
            ),
          ],
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Current Language: ${_getLanguageName(_currentLanguage)}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Total quotes: ${_service.quoteCount}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 32),

                const Text(
                  'Tap a button to show a zen quote',
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Context buttons
                const Text(
                  'Contexts',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => _showQuote(ZenContext.general),
                      child: const Text('General'),
                    ),
                    ElevatedButton(
                      onPressed: () => _showQuote(ZenContext.calculation),
                      child: const Text('Calculation'),
                    ),
                    ElevatedButton(
                      onPressed: () => _showQuote(ZenContext.equals),
                      child: const Text('Equals'),
                    ),
                    ElevatedButton(
                      onPressed: () => _showQuote(ZenContext.clear),
                      child: const Text('Clear'),
                    ),
                    ElevatedButton(
                      onPressed: () => _showQuote(ZenContext.error),
                      child: const Text('Error'),
                    ),
                    ElevatedButton(
                      onPressed: () => _showQuote(ZenContext.zero),
                      child: const Text('Zero'),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 24),

                const Text(
                  'Quotes with triggers',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                // Number triggers
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: List.generate(10, (index) {
                    final number = index.toString();
                    return ElevatedButton(
                      onPressed: () =>
                          _showQuote(ZenContext.calculation, trigger: number),
                      child: Text(number),
                    );
                  }),
                ),

                const SizedBox(height: 16),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () =>
                          _showQuote(ZenContext.equals, trigger: '10'),
                      child: const Text('10'),
                    ),
                    ElevatedButton(
                      onPressed: () =>
                          _showQuote(ZenContext.equals, trigger: '100'),
                      child: const Text('100'),
                    ),
                    ElevatedButton(
                      onPressed: () =>
                          _showQuote(ZenContext.equals, trigger: '1000'),
                      child: const Text('1000'),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 24),

                ElevatedButton.icon(
                  onPressed: _showRandomQuote,
                  icon: const Icon(Icons.shuffle),
                  label: const Text('Random Quote'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'en':
        return 'English';
      case 'ja':
        return '日本語';
      case 'zh':
      default:
        return '中文';
    }
  }
}
