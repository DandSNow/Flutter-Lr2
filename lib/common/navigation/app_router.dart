import 'package:go_router/go_router.dart';

import '../../features/laureate/presentation/view/laureate_detail_screen.dart';
import '../../features/laureate/presentation/view/laureate_list_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/laureates',
  routes: [
    GoRoute(
      path: '/laureates',
      name: 'laureates',
      builder: (_, __) => const LaureateListScreen(),
      routes: [
        GoRoute(
          path: ':id',
          name: 'laureate',
          builder: (_, state) =>
              LaureateDetailScreen(id: state.pathParameters['id']!),
        ),
      ],
    ),
  ],
);
