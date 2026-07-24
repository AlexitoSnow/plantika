import 'package:go_router/go_router.dart';

import 'package:plantika/core/router/app_routes.dart';
import 'package:plantika/features/add_custom_plant/add_custom_plant.dart';
import 'package:plantika/features/bot/bot.dart';
import 'package:plantika/features/catalog/catalog.dart';
import 'package:plantika/features/catalog/domain/domain.dart';
import 'package:plantika/features/catalog/presentation/providers/catalog_provider.dart';
import 'package:plantika/features/community/community.dart';
import 'package:plantika/features/garden/garden.dart';
import 'package:plantika/features/initial_setup/initial_setup.dart';
import 'package:plantika/features/market/domain/domain.dart';
import 'package:plantika/features/market/market.dart';
import 'package:plantika/features/market/presentation/providers/market_provider.dart';
import 'package:plantika/features/notifications/notifications.dart';
import 'package:plantika/features/onboarding/onboarding.dart';
import 'package:plantika/features/scanner/scanner.dart';
import 'package:plantika/features/settings/settings.dart';

import 'main_navigation_shell.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.intro,
  routes: [
    GoRoute(
      path: AppRoutes.intro,
      builder: (context, state) => const IntroView(),
    ),
    GoRoute(
      path: AppRoutes.welcome,
      builder: (context, state) => const WelcomeView(),
    ),
    GoRoute(
      path: AppRoutes.nameInput,
      builder: (context, state) {
        final destination = (state.extra as String?) ?? AppRoutes.quiz;
        return NameInputScreen(destinationRoute: destination);
      },
    ),
    GoRoute(
      path: AppRoutes.quiz,
      builder: (context, state) => const QuizView(),
    ),
    GoRoute(
      path: AppRoutes.quizResult,
      builder: (context, state) => const QuizResultView(),
    ),
    GoRoute(
      path: AppRoutes.initialSetup,
      builder: (context, state) {
        final isOnboarding = (state.extra as bool?) ?? false;
        return InitialSetupView(isOnboarding: isOnboarding);
      },
    ),
    GoRoute(
      path: AppRoutes.addCustomPlant,
      builder: (context, state) => const AddCustomPlantScreen(),
    ),
    GoRoute(
      path: '${AppRoutes.catalogDetail}/:id',
      builder: (context, state) {
        final plant =
            state.extra as CatalogPlant? ??
            mockCatalogPlants.firstWhere(
              (p) => p.id == state.pathParameters['id'],
              orElse: () => mockCatalogPlants.first,
            );
        return PlantDetailView(plant: plant);
      },
    ),
    GoRoute(
      path: AppRoutes.checkout,
      builder: (context, state) {
        final product =
            state.extra as MarketProduct? ?? mockMarketProducts.first;
        return CheckoutView(product: product);
      },
    ),
    GoRoute(
      path: AppRoutes.orderConfirmed,
      builder: (context, state) => const OrderConfirmedView(),
    ),
    GoRoute(
      path: AppRoutes.profileEdit,
      builder: (context, state) => const ProfileEditView(),
    ),
    GoRoute(
      path: AppRoutes.diagnosisScanner,
      builder: (context, state) => const PlantDiagnosisScannerView(),
    ),
    GoRoute(
      path: AppRoutes.notifications,
      builder: (context, state) => const NotificationsScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainNavigationShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.garden,
              builder: (context, state) => const GardenView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.catalog,
              builder: (context, state) => const CatalogView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.community,
              builder: (context, state) => const CommunityView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.market,
              builder: (context, state) => const MarketView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.settings,
              builder: (context, state) => const SettingsView(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(path: AppRoutes.bot, builder: (context, state) => const BotView()),
    GoRoute(
      path: AppRoutes.scanner,
      builder: (context, state) => const ScannerView(),
    ),
  ],
);
