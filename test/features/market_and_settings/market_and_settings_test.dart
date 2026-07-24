import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:plantika/features/market/domain/domain.dart';
import 'package:plantika/features/market/presentation/views/checkout_view.dart';
import 'package:plantika/features/market/presentation/views/market_view.dart';
import 'package:plantika/features/market/presentation/views/order_confirmed_view.dart';
import 'package:plantika/features/settings/presentation/providers/settings_provider.dart';
import 'package:plantika/features/settings/presentation/views/profile_edit_view.dart';
import 'package:plantika/features/settings/presentation/views/settings_view.dart';

void main() {
  testWidgets('MarketView renders products grid', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: MarketView())),
    );

    expect(find.text('Mercado'), findsOneWidget);
    expect(find.text('Monstera Albo'), findsOneWidget);
    expect(find.text('Cactus Set x3'), findsOneWidget);
  });

  testWidgets('CheckoutView renders payment summary and confirms payment', (
    WidgetTester tester,
  ) async {
    const testProduct = MarketProduct(
      id: 'monstera_albo',
      title: 'Monstera Albo',
      sellerName: 'NaturalShop',
      price: 45.0,
      rating: 4.9,
      shippingInfo: 'Envío \$3',
      badgeText: 'Comisión 8%',
      imageUrl: '🪴',
    );

    await tester.pumpWidget(
      const MaterialApp(home: CheckoutView(product: testProduct)),
    );

    expect(find.text('Confirmar Compra'), findsOneWidget);
    expect(find.text('NaturalShop'), findsOneWidget);
    expect(find.text('Ana G.'), findsOneWidget);
    expect(find.text('RESUMEN DE PAGO'), findsOneWidget);
    expect(find.text('Confirmar y pagar \$48.00'), findsOneWidget);
  });

  testWidgets('OrderConfirmedView displays confirmation text', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: OrderConfirmedView()));

    expect(find.text('¡Pedido confirmado!'), findsOneWidget);
    expect(find.text('Volver al mercado'), findsOneWidget);
  });

  testWidgets('SettingsView renders user header and menu items', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: SettingsView())),
    );

    expect(find.text('Ajustes'), findsOneWidget);
    expect(find.text('Usuario'), findsOneWidget);
    expect(find.text('Cuenta y Perfil'), findsWidgets);
  });

  testWidgets('ProfileEditView updates profile name and saves', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: ProfileEditView())),
    );

    expect(find.text('Usuario'), findsOneWidget);
    expect(find.text('Guardar cambios'), findsOneWidget);

    await tester.tap(find.text('Guardar cambios'));
    await tester.pump();

    expect(find.text('¡Guardado! ✓'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets(
    'Profile data from NameInputScreen persists to SettingsView and ProfileEditView',
    (WidgetTester tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      // Verify initial state
      expect(container.read(profileProvider).name, '');
      expect(container.read(profileProvider).email, '');

      // Update profile as NameInputScreen does
      container.read(profileProvider.notifier).updateName('Carlos García');
      container
          .read(profileProvider.notifier)
          .updateEmail('carlos@plantika.com');

      // Build SettingsView with the same ProviderContainer
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: SettingsView()),
        ),
      );

      expect(find.text('Carlos García'), findsOneWidget);
      expect(find.text('carlos@plantika.com'), findsOneWidget);
      expect(find.text('C'), findsOneWidget);

      // Build ProfileEditView with the same ProviderContainer
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: ProfileEditView()),
        ),
      );

      expect(find.text('Carlos García'), findsWidgets);
      expect(find.text('carlos@plantika.com'), findsWidgets);
    },
  );
}
