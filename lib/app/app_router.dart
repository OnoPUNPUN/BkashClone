import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/di/injection_container.dart';
import '../features/auth/domain/use_cases/get_registered_user.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/register_page.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/inbox/presentation/pages/inbox_page.dart';
import '../features/send_money/presentation/bloc/send_money_bloc.dart';
import '../features/send_money/presentation/bloc/send_money_events.dart';
import '../features/send_money/presentation/pages/send_money_page.dart';

GoRouter createAppRouter({
  GlobalKey<NavigatorState>? navigatorKey,
  List<NavigatorObserver>? observers,
}) {
  return GoRouter(
    navigatorKey: navigatorKey,
    observers: observers,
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
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/send-money',
        builder: (context, state) => BlocProvider(
          create: (_) => sl<SendMoneyBloc>()..add(const SendMoneyStarted()),
          child: const SendMoneyPage(),
        ),
      ),
      GoRoute(
        path: '/inbox',
        builder: (context, state) =>
            InboxPage(onBackToHome: () => context.go('/home')),
      ),
    ],
  );
}
