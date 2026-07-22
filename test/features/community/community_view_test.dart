import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:plantika/features/community/presentation/views/community_view.dart';

void main() {
  testWidgets('CommunityView renders posts list and bottom write post field', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: CommunityView())),
    );

    expect(find.text('Comunidad'), findsOneWidget);
    expect(find.text('AmanteDeLasPlantas24'), findsOneWidget);
    expect(find.text('EstudianteVerde'), findsOneWidget);
    expect(find.text('Escribir un post...'), findsOneWidget);
  });
}
