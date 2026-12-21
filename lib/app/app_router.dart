import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/di/injection_container.dart';
import '../features/auth/domain/use_cases/get_registered_user.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/register_page.dart';
import '../features/home/presentation/bloc/home_bloc.dart';
import '../features/home/presentation/bloc/home_events.dart';
import '../features/home/presentation/pages/home_page.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) async {
      final user = await sl<GetRegisteredUser>()();
      final isRegistering = state.matchedLocation == '/register';
      final isLogin = state.matchedLocation == '/login';

      if (user == null) return isRegistering ? null : '/register';
      if (isRegistering || state.matchedLocation == '/') {
        return Uri(
          path: '/login',
          queryParameters: {'phone': user.phone},
        ).toString();
      }
      if (isLogin && state.uri.queryParameters['phone'] != user.phone) {
        return Uri(
          path: '/login',
          queryParameters: {'phone': user.phone},
        ).toString();
      }
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SizedBox.shrink()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) =>
            LoginPage(phone: state.uri.queryParameters['phone'] ?? ''),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => BlocProvider(
          create: (_) => sl<HomeBloc>()..add(const HomeStarted()),
          child: const HomePage(),
        ),
      ),
    ],
  );
}
