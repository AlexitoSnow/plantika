import 'package:go_router/go_router.dart';

import 'package:plantika/features/features_screens.dart';

final appRouter = GoRouter(
  routes: [GoRoute(path: '/', builder: (_, _) => const SampleScreen())],
);
