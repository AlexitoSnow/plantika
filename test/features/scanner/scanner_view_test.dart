import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:plantika/features/scanner/presentation/views/scanner_view.dart';

void main() {
  testWidgets('ScannerView transitions through initial, scanning and success states',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: ScannerView(),
        ),
      ),
    );

    // Initial state
    final buttonFinder = find.text('Escanear esta zona');
    expect(buttonFinder, findsOneWidget);

    // Tap to scan
    await tester.tap(buttonFinder);
    await tester.pump();

    // Scanning state
    expect(find.text('Escaneando zona...'), findsOneWidget);
    expect(find.text('Analizando zona...'), findsOneWidget);

    // Advance time for simulated scan
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();

    // Success state
    expect(find.text('Compatibilidad de zona'), findsOneWidget);
    expect(find.text('98%'), findsOneWidget);
    expect(find.text('RECOMENDACIÓN PARA CACTUS'), findsOneWidget);
  });
}
