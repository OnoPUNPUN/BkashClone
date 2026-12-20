import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'core/errors/app_error_handler.dart';
import 'core/di/injection_container.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  AppErrorHandler.install();
  runApp(const BkashCloneApp());
}
