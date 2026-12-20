import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

class FingerprintIconButton extends StatelessWidget {
  const FingerprintIconButton({
    this.onTap,
    this.size = 36,
    this.color = AppColors.primary,
    super.key,
  });

  final VoidCallback? onTap;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _CornerBracketPainter(color: color),
          child: Center(
            child: Icon(
              Icons.fingerprint,
              color: color,
              size: size * 0.68,
            ),
          ),
        ),
      ),
    );
  }
}

class _CornerBracketPainter extends CustomPainter {
  const _CornerBracketPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const cornerLength = 9.0;
    const radius = 5.0;
    final w = size.width;
    final h = size.height;

    final path = Path()
      // Top-left
      ..moveTo(1, cornerLength)
      ..lineTo(1, radius)
      ..quadraticBezierTo(1, 1, radius, 1)
      ..lineTo(cornerLength, 1)
      // Top-right
      ..moveTo(w - cornerLength, 1)
      ..lineTo(w - radius, 1)
      ..quadraticBezierTo(w - 1, 1, w - 1, radius)
      ..lineTo(w - 1, cornerLength)
      // Bottom-left
      ..moveTo(1, h - cornerLength)
      ..lineTo(1, h - radius)
      ..quadraticBezierTo(1, h - 1, radius, h - 1)
      ..lineTo(cornerLength, h - 1)
      // Bottom-right
      ..moveTo(w - cornerLength, h - 1)
      ..lineTo(w - radius, h - 1)
      ..quadraticBezierTo(w - 1, h - 1, w - 1, h - radius)
      ..lineTo(w - 1, h - cornerLength);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _CornerBracketPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
