import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  const AppColors._();
  // Brand
  static const Color primary = Color(0xFFE2136E);
  static const Color primaryDark = Color(0xFFC20250);
  static const Color primaryLight = Color(0xFFF06292);

  // Pink surfaces
  static const Color pink50 = Color(0xFFFFF4F8);
  static const Color pink100 = Color(0xFFFCE8F1);
  static const Color pink200 = Color(0xFFF5C5D9);

  // Backgrounds
  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F3F4);

  // Typography
  static const Color textPrimary = Color(0xFF242124);
  static const Color textSecondary = Color(0xFF777278);
  static const Color textHint = Color(0xFFAAA4A8);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Borders & dividers
  static const Color border = Color(0xFFECE8EA);
  static const Color divider = Color(0xFFF0ECEE);

  // Status
  static const Color success = Color(0xFF269B69);
  static const Color error = Color(0xFFD93652);
  static const Color warning = Color(0xFFE7A23B);
  static const Color info = Color(0xFF438DBB);

  // Home header
  static const Color headerPink = Color(0xFFE2136E);
  static const Color headerPinkDark = Color(0xFFB90955);
  static const Color headerPinkLight = Color(0xFFFF438B);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [headerPinkLight, primary, headerPinkDark],
  );

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [headerPinkLight, primary, headerPinkDark],
  );
}
