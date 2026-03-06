import 'dart:async';
import 'package:flutter/material.dart';
import '../models/zen_quote.dart';

/// A widget that displays a zen quote with elegant animations
class ZenQuoteWidget extends StatefulWidget {
  const ZenQuoteWidget({
    required this.quote,
    required this.onDismiss,
    super.key,
    this.autoDismissDuration = const Duration(seconds: 3),
    this.backgroundColor,
    this.textColor,
    this.accentColor,
    this.icon,
    this.showCloseButton = true,
  });

  /// The quote to display
  final ZenQuote quote;

  /// Callback when the quote is dismissed
  final VoidCallback onDismiss;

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

  @override
  State<ZenQuoteWidget> createState() => _ZenQuoteWidgetState();
}

class _ZenQuoteWidgetState extends State<ZenQuoteWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  Timer? _autoDismissTimer;
  bool _isDismissed = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();

    // Auto-dismiss after duration using Timer (can be cancelled)
    _autoDismissTimer = Timer(widget.autoDismissDuration, () {
      if (mounted && !_isDismissed) {
        _dismiss();
      }
    });
  }

  @override
  void dispose() {
    _isDismissed = true;
    _autoDismissTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _dismiss() async {
    if (_isDismissed) return;
    _isDismissed = true;

    await _controller.reverse();
    if (mounted) {
      widget.onDismiss();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final bgColor =
        widget.backgroundColor ?? colorScheme.surface.withValues(alpha: 0.95);
    final txtColor = widget.textColor ?? colorScheme.onSurface;
    final accent = widget.accentColor ?? colorScheme.primary;
    final iconData = widget.icon ?? Icons.spa_outlined;

    return GestureDetector(
      onTap: _dismiss,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  offset: const Offset(0, 4),
                  blurRadius: 12,
                ),
              ],
            ),
            child: Row(
              children: [
                // Icon
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(iconData, color: accent, size: 20),
                ),
                const SizedBox(width: 16),

                // Quote text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.quote.text,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: txtColor,
                          height: 1.5,
                          letterSpacing: 0.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      if (widget.quote.author != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          '— ${widget.quote.author}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            color: txtColor.withValues(alpha: 0.7),
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(width: 16),

                // Close button
                if (widget.showCloseButton)
                  GestureDetector(
                    onTap: _dismiss,
                    child: Icon(
                      Icons.close,
                      color: txtColor.withValues(alpha: 0.5),
                      size: 18,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
