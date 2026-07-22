import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:plantika/features/add_custom_plant/presentation/views/add_custom_plant_screen.dart';

void main() {
  testWidgets('AddCustomPlantScreen renders form fields and action button',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: AddCustomPlantScreen(),
        ),
      ),
    );

    expect(find.text('Registrar mi planta'), findsOneWidget);
    expect(find.text('Añadir foto'), findsOneWidget);
    expect(find.text('Apodo de la planta'), findsOneWidget);
    expect(find.text('Especie'), findsOneWidget);
    expect(find.text('Tamaño actual'), findsOneWidget);
    expect(find.text('Pequeña'), findsOneWidget);
    expect(find.text('Mediana'), findsOneWidget);
    expect(find.text('Grande'), findsOneWidget);
    expect(find.text('Agregar al Jardín'), findsOneWidget);
  });
}
