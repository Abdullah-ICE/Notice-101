import 'package:go_router/go_router.dart';

import '../../features/notices/presentation/views/notices_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'notices',
      builder: (context, state) => const NoticesScreen(),
    ),
  ],
);
