import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:plantika/features/onboarding/presentation/views/quiz_view.dart';
import 'package:plantika/features/onboarding/presentation/views/welcome_view.dart';

void main() {
  testWidgets('Onboarding WelcomeView renders correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: WelcomeView(),
      ),
    );

    expect(find.text('Bienvenido a\nPlantika'), findsOneWidget);
    expect(find.text('Primera vez'), findsOneWidget);
    expect(find.text('Ya tengo planta'), findsOneWidget);
  });

  testWidgets('QuizView navigates through steps and selects options',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: QuizView(),
        ),
      ),
    );

    // Question 1
    expect(find.text('Pregunta 1 de 4'), findsOneWidget);
    expect(find.text('¿Cuántos días trabajas a la semana?'), findsOneWidget);

    // Select option and advance
    await tester.tap(find.text('1-3 días'));
    await tester.pump();

    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();

    // Question 2
    expect(find.text('Pregunta 2 de 4'), findsOneWidget);
    expect(find.text('¿Cuánto tiempo libre tienes al día?'), findsOneWidget);
  });
}
