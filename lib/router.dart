import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/presentation/screens/home_screen.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/presentation/screens/login_screen.dart';
import 'package:plantilla_flutter_arquitectura_limpia/features/auth/presentation/screens/splash_screen.dart';
import 'package:plantilla_flutter_arquitectura_limpia/router_notifier.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final notifier = RouterNotifier(ref);

  ref.onDispose(notifier.dispose);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: notifier,
    redirect: notifier.redirect,
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
    ],
  );
});
