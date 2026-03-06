import 'package:flutter/material.dart';
import '../models/zen_quote.dart';
import 'zen_quote_widget.dart';

/// An overlay that displays zen quotes on top of other content
///
/// This widget provides a convenient way to show zen quotes as an overlay
/// without needing to manage the overlay manually.
class ZenQuoteOverlay extends StatefulWidget {
  const ZenQuoteOverlay({
    required this.child,
    super.key,
    this.quote,
    this.onDismiss,
    this.autoDismissDuration = const Duration(seconds: 3),
    this.backgroundColor,
    this.textColor,
    this.accentColor,
    this.icon,
    this.showCloseButton = true,
    this.position = ZenQuotePosition.top,
  });

  /// The child widget to display below the overlay
  final Widget child;

  /// The quote to display (null means no quote is shown)
  final ZenQuote? quote;

  /// Callback when the quote is dismissed
  final VoidCallback? onDismiss;

  /// Duration before auto-dismiss (default: 3 seconds)
  final Duration autoDismissDuration;

  /// Background color (defaults to theme surface color)
  final Color? backgroundColor;

  /// Text color (defaults to theme text color)
  final Color? textColor;

  /// Accent color for icon (defaults to theme primary color)
  final Color? accentColor;

  /// Icon to display (defaults to spa icon)
  final IconData? icon;

  /// Whether to show the close button
  final bool showCloseButton;

  /// Position of the quote overlay
  final ZenQuotePosition position;

  @override
  State<ZenQuoteOverlay> createState() => _ZenQuoteOverlayState();
}

class _ZenQuoteOverlayState extends State<ZenQuoteOverlay> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main content
        widget.child,

        // Quote overlay
        if (widget.quote != null)
          Positioned(
            top: widget.position == ZenQuotePosition.top ? 0 : null,
            bottom: widget.position == ZenQuotePosition.bottom ? 0 : null,
            left: 0,
            right: 0,
            child: SafeArea(
              child: ZenQuoteWidget(
                quote: widget.quote!,
                onDismiss: widget.onDismiss ?? () {},
                autoDismissDuration: widget.autoDismissDuration,
                backgroundColor: widget.backgroundColor,
                textColor: widget.textColor,
                accentColor: widget.accentColor,
                icon: widget.icon,
                showCloseButton: widget.showCloseButton,
              ),
            ),
          ),
      ],
    );
  }
}

/// Position of the zen quote overlay
enum ZenQuotePosition {
  /// Display at the top of the screen
  top,

  /// Display at the bottom of the screen
  bottom,
}
