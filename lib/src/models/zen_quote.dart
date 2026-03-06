import 'zen_context.dart';

/// Zen quote model
class ZenQuote {
  const ZenQuote({
    required this.text,
    required this.context,
    this.trigger,
    this.author,
  });

  /// The quote text
  final String text;

  /// The context in which this quote should appear
  final ZenContext context;

  /// Optional trigger condition (e.g., specific number or result)
  final String? trigger;

  /// Optional author or source
  final String? author;

  @override
  String toString() =>
      'ZenQuote(text: $text, context: $context, trigger: $trigger)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ZenQuote &&
          runtimeType == other.runtimeType &&
          text == other.text &&
          context == other.context &&
          trigger == other.trigger;

  @override
  int get hashCode => text.hashCode ^ context.hashCode ^ trigger.hashCode;
}
