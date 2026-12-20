import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'core/errors/app_error_handler.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AppErrorHandler.install();
  runApp(const BkashCloneApp());
}
