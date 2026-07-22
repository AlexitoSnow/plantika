import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:plantika/features/bot/presentation/views/bot_view.dart';
import 'package:plantika/features/scanner/presentation/views/plant_diagnosis_scanner_view.dart';

void main() {
  testWidgets('BotView renders smart action chips for diagnosis and zone scanner',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: BotView(),
        ),
      ),
    );

    expect(find.text('Plantika Bot'), findsOneWidget);
    expect(find.text('Diagnosticar mi planta'), findsOneWidget);
    expect(find.text('Escanear zona'), findsOneWidget);
  });

  testWidgets('PlantDiagnosisScannerView renders scanner and handles diagnosis',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PlantDiagnosisScannerView(),
      ),
    );

    expect(find.text('Diagnóstico de Planta'), findsOneWidget);
    expect(find.text('Diagnosticar mi planta'), findsOneWidget);

    await tester.tap(find.text('Diagnosticar mi planta'));
    await tester.pump();

    expect(find.text('Analizando hojas...'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));

    expect(find.text('Diagnóstico: Falta de luz'), findsOneWidget);
    expect(find.text('Productos que te pueden ayudar'), findsOneWidget);
  });
}
