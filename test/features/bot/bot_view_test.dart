import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:plantika/features/bot/presentation/views/bot_view.dart';

void main() {
  testWidgets('BotView sends message and displays bot response with typing delay',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: BotView(),
        ),
      ),
    );

    // Verify initial welcome message from bot
    await tester.pump(const Duration(seconds: 3));
    expect(find.textContaining('Soy Plantika Bot'), findsOneWidget);

    // Enter text in input field
    final inputFinder = find.byType(TextField);
    await tester.enterText(inputFinder, '¿Cada cuánto debo regar?');
    await tester.pump();

    // Tap send button
    final sendButtonFinder = find.byIcon(Icons.arrow_forward);
    await tester.tap(sendButtonFinder);
    await tester.pump();

    // Verify typing indicator
    expect(find.text('Escribiendo...'), findsOneWidget);

    // Advance 1 second delay for bot answer plus animation time
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    // Verify static response replacing typing indicator
    expect(find.textContaining('te sugiero revisar la tierra antes'), findsOneWidget);
  });
}
