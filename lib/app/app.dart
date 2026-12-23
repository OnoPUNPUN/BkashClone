import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

import '../core/di/injection_container.dart';
import '../core/network/internet_checker.dart';
import '../core/network/internet_guard.dart';
import '../core/theme/app_theme.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/home/presentation/bloc/home_bloc.dart';
import '../features/inbox/presentation/bloc/inbox_bloc.dart';
import 'app_router.dart';

class BkashCloneApp extends StatefulWidget {
  const BkashCloneApp({super.key});

  @override
  State<BkashCloneApp> createState() => _BkashCloneAppState();
}

class _BkashCloneAppState extends State<BkashCloneApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  final _guardKey = GlobalKey<InternetGuardState>();
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter(
      navigatorKey: _navigatorKey,
      observers: [
        InternetRouteObserver(
          () => _guardKey.currentState?.checkConnectivity(),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<AuthBloc>()),
        BlocProvider(create: (_) => sl<HomeBloc>()),
        BlocProvider(create: (_) => sl<InboxBloc>()),
      ],
      child: ToastificationWrapper(
        child: MaterialApp.router(
          title: 'bKash',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          routerConfig: _router,
          builder: (context, child) => InternetGuard(
            key: _guardKey,
            checker: sl<InternetChecker>(),
            navigatorKey: _navigatorKey,
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
