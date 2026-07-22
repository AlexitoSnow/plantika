import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:plantika/features/notifications/presentation/views/notifications_screen.dart';

void main() {
  testWidgets('NotificationsScreen renders notifications list and settings action',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: NotificationsScreen(),
        ),
      ),
    );

    expect(find.text('Notificaciones'), findsOneWidget);
    expect(find.text('💧 Recordatorio de Riego'), findsOneWidget);
    expect(find.text('🌿 Diagnóstico Listo'), findsOneWidget);
    expect(find.text('💬 Nuevo Comentario'), findsOneWidget);
    expect(find.byIcon(Icons.settings), findsOneWidget);
  });
}
