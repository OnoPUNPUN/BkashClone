import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

import '../../theme/app_colors.dart';

abstract final class AppToast {
  const AppToast._();

  static void error(
    BuildContext context,
    String message, {
    String? title,
  }) {
    _show(
      context,
      message: message,
      title: title,
      type: ToastificationType.error,
      color: AppColors.error,
    );
  }

  static void success(
    BuildContext context,
    String message, {
    String? title,
  }) {
    _show(
      context,
      message: message,
      title: title,
      type: ToastificationType.success,
      color: AppColors.success,
    );
  }

  static void info(
    BuildContext context,
    String message, {
    String? title,
  }) {
    _show(
      context,
      message: message,
      title: title,
      type: ToastificationType.info,
      color: AppColors.primary,
    );
  }

  static void _show(
    BuildContext context, {
    required String message,
    required ToastificationType type,
    required Color color,
    String? title,
  }) {
    toastification.show(
      context: context,
      type: type,
      style: ToastificationStyle.fillColored,
      primaryColor: color,
      backgroundColor: color,
      foregroundColor: AppColors.textOnPrimary,
      title: Text(
        title ?? message,
        style: const TextStyle(
          color: AppColors.textOnPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      description: title != null
          ? Text(
              message,
              style: const TextStyle(
                color: AppColors.textOnPrimary,
                fontSize: 13,
              ),
            )
          : null,
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 3),
      borderRadius: BorderRadius.circular(10),
      showProgressBar: false,
    );
  }
}
