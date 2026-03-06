# ZenQuoteKit

A Flutter package for displaying contextual zen quotes with elegant animations. Perfect for mindfulness apps, calculators, and productivity tools.

## Features

- 🎯 **Contextual Quotes**: Display quotes based on specific contexts (calculation, error, clear, etc.)
- 🌍 **Multi-language Support**: Built-in collections in Chinese, English, and Japanese
- 🎨 **Elegant Animations**: Smooth fade and slide animations
- 🎭 **Customizable**: Custom colors, icons, and styling
- 📱 **Responsive**: Works on all screen sizes
- 🧘 **Rich Collections**: 30+ quotes per language
- 🔧 **Extensible**: Easy to add your own quotes
- 📦 **Overlay Widget**: Convenient overlay component for easy integration

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  zen_quote_kit: ^0.1.0
```

## Usage

### Basic Usage

```dart
import 'package:zen_quote_kit/zen_quote_kit.dart';

// Create a service (defaults to Chinese)
final service = ZenQuoteService();

// Get a quote for a specific context
final quote = service.getQuote(ZenContext.general);

// Display the quote
if (quote != null) {
  showDialog(
    context: context,
    barrierColor: Colors.transparent,
    builder: (context) => ZenQuoteWidget(
      quote: quote,
      onDismiss: () => Navigator.pop(context),
    ),
  );
}
```

### Multi-language Support

```dart
// English quotes
final englishService = ZenQuoteService(language: 'en');

// Japanese quotes
final japaneseService = ZenQuoteService(language: 'ja');

// Chinese quotes (default)
final chineseService = ZenQuoteService(language: 'zh');
```

### Using ZenQuoteOverlay

The easiest way to display quotes:

```dart
class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final service = ZenQuoteService();
  ZenQuote? currentQuote;

  void showQuote() {
    setState(() {
      currentQuote = service.getQuote(ZenContext.general);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ZenQuoteOverlay(
      quote: currentQuote,
      onDismiss: () => setState(() => currentQuote = null),
      position: ZenQuotePosition.top,
      child: Scaffold(
        body: YourContent(),
        floatingActionButton: FloatingActionButton(
          onPressed: showQuote,
          child: Icon(Icons.spa),
        ),
      ),
    );
  }
}
```

### With Trigger

Get quotes that match specific triggers (like numbers):

```dart
// Get a quote for calculation context with trigger "1"
final quote = service.getQuote(
  ZenContext.calculation,
  trigger: '1',
);
```

### Custom Quotes

Create your own quote collection:

```dart
final customQuotes = [
  ZenQuote(
    text: 'Your custom quote',
    context: ZenContext.general,
    author: 'Author Name',
  ),
];

final service = ZenQuoteService(quotes: customQuotes);
```

### Mixing Languages

Combine quotes from multiple languages:

```dart
import 'package:zen_quote_kit/zen_quote_kit.dart';

final mixedQuotes = [
  ...chineseQuotes,
  ...englishQuotes,
  ...japaneseQuotes,
];

final service = ZenQuoteService(quotes: mixedQuotes);
```

### Probability Control

Control when quotes should appear:

```dart
if (service.shouldShowQuote(probability: 0.3)) {
  // Show quote 30% of the time
  final quote = service.getQuote(ZenContext.general);
  // Display quote...
}
```

### Customization

Customize the appearance:

```dart
ZenQuoteWidget(
  quote: quote,
  onDismiss: () => Navigator.pop(context),
  backgroundColor: Colors.blue.shade50,
  textColor: Colors.blue.shade900,
  accentColor: Colors.blue,
  icon: Icons.favorite,
  showCloseButton: true,
  autoDismissDuration: Duration(seconds: 5),
)
```

## Contexts

Available contexts for quotes:

- `ZenContext.calculation` - During calculations
- `ZenContext.equals` - When equals is pressed
- `ZenContext.clear` - When clear is pressed
- `ZenContext.error` - When an error occurs
- `ZenContext.zero` - Zero-related context
- `ZenContext.general` - General quotes (fallback)

## Built-in Quotes

The package includes 30+ zen quotes in each language:

### Chinese (中文)
- Number-specific quotes (0-9, 10, 100, 1000)
- Context-specific quotes (calculation, clear, error)
- General zen wisdom

### English
- Translated zen wisdom
- Western philosophical quotes
- Mindfulness sayings

### Japanese (日本語)
- Traditional zen teachings
- Buddhist wisdom
- Japanese proverbs

## Example

See the [example](example/) directory for a complete example app demonstrating:
- All contexts
- All triggers
- Multi-language support
- Custom styling
- Overlay usage

## API Reference

### ZenQuoteService

Main service for managing quotes.

**Constructor:**
```dart
ZenQuoteService({
  List<ZenQuote>? quotes,
  Random? random,
  String language = 'zh',
})
```

**Methods:**
- `getQuote(ZenContext context, {String? trigger})` - Get a quote for context
- `getRandomQuote()` - Get a random quote
- `shouldShowQuote({double probability})` - Check if quote should show
- `getQuotesForContext(ZenContext context)` - Get all quotes for context
- `allQuotes` - Get all available quotes
- `quoteCount` - Get total number of quotes

### ZenQuote

Model representing a zen quote.

**Properties:**
- `text` - The quote text
- `context` - The context (ZenContext enum)
- `trigger` - Optional trigger condition
- `author` - Optional author name

### ZenQuoteWidget

Widget for displaying quotes with animations.

**Properties:**
- `quote` - The ZenQuote to display
- `onDismiss` - Callback when dismissed
- `autoDismissDuration` - Duration before auto-dismiss
- `backgroundColor` - Custom background color
- `textColor` - Custom text color
- `accentColor` - Custom accent color
- `icon` - Custom icon
- `showCloseButton` - Whether to show close button

### ZenQuoteOverlay

Convenient overlay widget for displaying quotes.

**Properties:**
- `child` - The widget to display below the overlay
- `quote` - The quote to display (null = no quote)
- `onDismiss` - Callback when dismissed
- `position` - Position (top or bottom)
- All ZenQuoteWidget properties

## License

MIT License - see LICENSE file for details.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### Adding New Languages

To add a new language:

1. Create a new file in `lib/src/data/quotes_yourlanguage.dart`
2. Follow the same structure as existing language files
3. Update `ZenQuoteService._getDefaultQuotes()` to support your language
4. Submit a PR!

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for version history.
