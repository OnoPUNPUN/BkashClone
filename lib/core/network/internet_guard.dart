import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../common/widgets/no_internet_dialog.dart';
import 'internet_checker.dart';

class InternetRouteObserver extends NavigatorObserver {
  InternetRouteObserver(this.onRouteChanged);

  final VoidCallback onRouteChanged;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    if (route is PageRoute) {
      onRouteChanged();
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (newRoute is PageRoute) {
      onRouteChanged();
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    if (previousRoute is PageRoute) {
      onRouteChanged();
    }
  }
}

class InternetGuard extends StatefulWidget {
  const InternetGuard({
    required this.checker,
    required this.navigatorKey,
    required this.child,
    this.pollInterval = const Duration(seconds: 5),
    super.key,
  });

  final InternetChecker checker;
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;
  final Duration pollInterval;

  @override
  State<InternetGuard> createState() => InternetGuardState();
}

class InternetGuardState extends State<InternetGuard>
    with WidgetsBindingObserver {
  Timer? _timer;
  bool _isChecking = false;
  bool _isDialogVisible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => checkConnectivity());
    _timer = Timer.periodic(widget.pollInterval, (_) => checkConnectivity());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      checkConnectivity();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> checkConnectivity() async {
    if (!mounted || _isChecking || _isDialogVisible) return;
    _isChecking = true;
    try {
      final online = await widget.checker.hasInternet();
      if (!mounted || online || _isDialogVisible) return;

      final dialogContext = widget.navigatorKey.currentContext;
      if (dialogContext == null || !dialogContext.mounted) return;

      _isDialogVisible = true;
      await NoInternetDialog.show(dialogContext);
      _isDialogVisible = false;
    } finally {
      _isChecking = false;
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
