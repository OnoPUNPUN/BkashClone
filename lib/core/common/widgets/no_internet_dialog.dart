import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';

class NoInternetDialog extends StatelessWidget {
  const NoInternetDialog({this.onOkPressed, super.key});

  final VoidCallback? onOkPressed;

  static Future<void> show(BuildContext context, {VoidCallback? onOk}) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => NoInternetDialog(onOkPressed: onOk),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.wifi_off_rounded, color: AppColors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'No Internet',
                style: Theme.of(context).dialogTheme.titleTextStyle,
              ),
            ),
          ],
        ),
        content: const Text(
          'Check your internet connectivity and try again.',
        ),
        actions: [
          TextButton(
            onPressed: onOkPressed ?? () => SystemNavigator.pop(),
            child: const Text(
              'OK',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
