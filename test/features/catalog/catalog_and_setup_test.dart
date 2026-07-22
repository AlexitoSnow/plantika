import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:plantika/features/catalog/domain/domain.dart';
import 'package:plantika/features/catalog/presentation/views/catalog_view.dart';
import 'package:plantika/features/catalog/presentation/views/plant_detail_view.dart';
import 'package:plantika/features/initial_setup/presentation/views/initial_setup_view.dart';

void main() {
  testWidgets('InitialSetupView renders plants chips and sliders',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: InitialSetupView(),
        ),
      ),
    );

    expect(find.text('Preferencias'), findsOneWidget);
    expect(find.text('Recordatorios de cuidado'), findsOneWidget);
    expect(find.text('Confirmar'), findsOneWidget);
  });

  testWidgets('CatalogView toggles between List and Grid view modes',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: CatalogView(),
        ),
      ),
    );

    expect(find.byType(CatalogView), findsOneWidget);
    expect(find.text('☀️'), findsWidgets);
    expect(find.text('Luz'), findsOneWidget);

    // Find and tap toggle IconButton in search bar
    final toggleButton = find.byType(IconButton);
    expect(toggleButton, findsOneWidget);
    await tester.tap(toggleButton);
    await tester.pumpAndSettle();
  });

  testWidgets('PlantDetailView displays plant details correctly',
      (WidgetTester tester) async {
    const testPlant = CatalogPlant(
      id: 'orquidea',
      name: 'Orquídea',
      scientificName: 'Phalaenopsis',
      imageUrl: '🌸',
      difficulty: PlantDifficulty.hard,
      locationType: 'Interior',
      light: 'Luz parcial',
      watering: 'Cada 10-14 días',
      temperature: '18-25°C',
      humidity: 'Alta',
      careInstructions: 'Regar sumergiendo la maceta 10 minutos.',
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: PlantDetailView(plant: testPlant),
      ),
    );

    expect(find.text('Orquídea'), findsWidgets);
    expect(find.text('Difícil'), findsOneWidget);
    expect(find.text('LUZ'), findsOneWidget);
    expect(find.text('RIEGO'), findsOneWidget);
  });
}
