import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/pages/home_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/touring/presentation/pages/touring_page.dart';
import '../../features/touring/presentation/pages/touring_history_page.dart';
import '../../features/touring/presentation/pages/touring_detail_page.dart';

class AppRouter {
  AppRouter._();

  static const String splash = '/';
  static const String home = '/home';
  static const String login = '/login';
  static const String touring = '/touring';
  static const String touringHistory = '/touring/history';

  static GoRouter createRouter(AuthBloc authBloc) {
    return GoRouter(
      initialLocation: splash,
      debugLogDiagnostics: true,
      refreshListenable: authBloc,
      redirect: (context, state) {
        final location = state.uri.path;
        switch (authBloc.state.status) {
          case AuthStatus.unknown:
            return location == splash ? null : splash;
          case AuthStatus.unauthenticated:
            if (location == splash || location == login) return null;
            return login;
          case AuthStatus.authenticated:
            if (location == splash || location == login) return home;
            return null;
        }
      },
      routes: [
        GoRoute(
          path: splash,
          name: 'splash',
          builder: (context, state) => const SplashPage(),
        ),
        GoRoute(
          path: login,
          name: 'login',
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          path: home,
          name: 'home',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: touring,
          name: 'touring',
          builder: (context, state) => const TouringPage(),
        ),
        GoRoute(
          path: touringHistory,
          name: 'touring-history',
          builder: (context, state) => const TouringHistoryPage(),
        ),
        GoRoute(
          path: '/touring/:id',
          name: 'touring-detail',
          builder: (context, state) => TouringDetailPage(
            tourId: state.pathParameters['id']!,
          ),
        ),
      ],
      errorBuilder: (context, state) => Scaffold(
        body: Center(
          child: Text(
            'Page not found: ${state.uri}',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
      ),
    );
  }
}
