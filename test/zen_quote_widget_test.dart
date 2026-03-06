import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zen_quote_kit/zen_quote_kit.dart';

void main() {
  group('ZenQuoteWidget', () {
    testWidgets('should display quote text', (tester) async {
      const quote = ZenQuote(
        text: 'Test zen quote',
        context: ZenContext.general,
      );

      bool dismissed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenQuoteWidget(
              quote: quote,
              onDismiss: () => dismissed = true,
              autoDismissDuration: const Duration(seconds: 10),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Test zen quote'), findsOneWidget);
      expect(dismissed, isFalse);
    });

    testWidgets('should display author when provided', (tester) async {
      const quote = ZenQuote(
        text: 'Test quote',
        context: ZenContext.general,
        author: 'Test Author',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenQuoteWidget(
              quote: quote,
              onDismiss: () {},
              autoDismissDuration: const Duration(seconds: 10),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Test quote'), findsOneWidget);
      expect(find.text('— Test Author'), findsOneWidget);
    });

    testWidgets('should show close button by default', (tester) async {
      const quote = ZenQuote(text: 'Test', context: ZenContext.general);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenQuoteWidget(
              quote: quote,
              onDismiss: () {},
              autoDismissDuration: const Duration(seconds: 10),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.close), findsOneWidget);
    });

    testWidgets('should hide close button when showCloseButton is false', (
      tester,
    ) async {
      const quote = ZenQuote(text: 'Test', context: ZenContext.general);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenQuoteWidget(
              quote: quote,
              onDismiss: () {},
              showCloseButton: false,
              autoDismissDuration: const Duration(seconds: 10),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.close), findsNothing);
    });

    testWidgets('should call onDismiss when close button tapped', (
      tester,
    ) async {
      const quote = ZenQuote(text: 'Test', context: ZenContext.general);

      bool dismissed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenQuoteWidget(
              quote: quote,
              onDismiss: () => dismissed = true,
              autoDismissDuration: const Duration(seconds: 10),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();

      expect(dismissed, isTrue);
    });

    testWidgets('should call onDismiss when tapped anywhere', (tester) async {
      const quote = ZenQuote(text: 'Test', context: ZenContext.general);

      bool dismissed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenQuoteWidget(
              quote: quote,
              onDismiss: () => dismissed = true,
              autoDismissDuration: const Duration(seconds: 10),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      await tester.tap(find.text('Test'));
      await tester.pumpAndSettle();

      expect(dismissed, isTrue);
    });

    testWidgets('should auto-dismiss after duration', (tester) async {
      const quote = ZenQuote(text: 'Test', context: ZenContext.general);

      bool dismissed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenQuoteWidget(
              quote: quote,
              onDismiss: () => dismissed = true,
              autoDismissDuration: const Duration(milliseconds: 100),
            ),
          ),
        ),
      );

      // Pump once to build the widget
      await tester.pump();
      expect(dismissed, isFalse);

      // Advance time by 100ms to trigger auto-dismiss
      await tester.pump(const Duration(milliseconds: 100));
      // Pump again to process the dismiss animation
      await tester.pumpAndSettle();

      expect(dismissed, isTrue);
    });

    testWidgets('should display custom icon', (tester) async {
      const quote = ZenQuote(text: 'Test', context: ZenContext.general);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenQuoteWidget(
              quote: quote,
              onDismiss: () {},
              icon: Icons.favorite,
              autoDismissDuration: const Duration(seconds: 10),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.favorite), findsOneWidget);
    });

    testWidgets('should use custom colors', (tester) async {
      const quote = ZenQuote(text: 'Test', context: ZenContext.general);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenQuoteWidget(
              quote: quote,
              onDismiss: () {},
              backgroundColor: Colors.red,
              textColor: Colors.blue,
              accentColor: Colors.green,
              autoDismissDuration: const Duration(seconds: 10),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      final container = tester.widget<Container>(
        find
            .descendant(
              of: find.byType(ZenQuoteWidget),
              matching: find.byType(Container),
            )
            .first,
      );

      expect((container.decoration as BoxDecoration).color, Colors.red);
    });

    testWidgets('should animate in', (tester) async {
      const quote = ZenQuote(text: 'Test', context: ZenContext.general);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZenQuoteWidget(
              quote: quote,
              onDismiss: () {},
              autoDismissDuration: const Duration(seconds: 10),
            ),
          ),
        ),
      );

      // Initially should be animating - find transitions within ZenQuoteWidget
      expect(
        find.descendant(
          of: find.byType(ZenQuoteWidget),
          matching: find.byType(FadeTransition),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(ZenQuoteWidget),
          matching: find.byType(SlideTransition),
        ),
        findsOneWidget,
      );

      // After animation completes
      await tester.pumpAndSettle();
      expect(find.text('Test'), findsOneWidget);
    });
  });
}
