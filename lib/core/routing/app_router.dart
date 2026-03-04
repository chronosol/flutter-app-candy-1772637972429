import 'package:go_router/go_router.dart';
import 'package:candy_crush_clone/features/game/presentation/screens/game_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: <GoRoute>[
    GoRoute(
      path: '/',
      builder: (context, state) => const GameScreen(),
    ),
  ],
);
