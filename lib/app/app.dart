import 'package:material_ui/material_ui.dart';

import '../core/theme/app_theme.dart';

class BkashCloneApp extends StatelessWidget {
  const BkashCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'bKash',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SizedBox.shrink(),
    );
  }
}
