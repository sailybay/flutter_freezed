import 'package:go_router/go_router.dart';
import '../views/home/home_screen.dart';
import '../views/details/details_screen.dart';
import '../views/profile/profile_screen.dart';

/// Конфигурация маршрутов приложения.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/details/:id',
      name: 'details',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        final name = state.uri.queryParameters['name'] ?? 'Unknown';
        return DetailsScreen(id: id, name: name);
      },
    ),
    GoRoute(
      path: '/profile',
      name: 'profile',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final username = extra?['username'] as String? ?? 'Guest';
        return ProfileScreen(username: username);
      },
    ),
  ],
);
