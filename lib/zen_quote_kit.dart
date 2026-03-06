library;

/// ZenQuoteKit - A Flutter package for displaying contextual zen quotes
///
/// This package provides a simple way to add zen quotes to your Flutter app
/// with elegant animations and contextual awareness.
///
/// Example:
/// ```dart
/// final service = ZenQuoteService();
/// final quote = service.getQuote(ZenContext.general);
///
/// if (quote != null) {
///   showDialog(
///     context: context,
///     builder: (context) => ZenQuoteWidget(
///       quote: quote,
///       onDismiss: () => Navigator.pop(context),
///     ),
///   );
/// }
/// ```

// Models
export 'src/models/zen_quote.dart';
export 'src/models/zen_context.dart';

// Services
export 'src/services/zen_quote_service.dart';

// Widgets
export 'src/widgets/zen_quote_widget.dart';
export 'src/widgets/zen_quote_overlay.dart';

// Data (optional - users can import if they want to use specific language quotes)
export 'src/data/quotes_chinese.dart';
export 'src/data/quotes_english.dart';
export 'src/data/quotes_japanese.dart';
