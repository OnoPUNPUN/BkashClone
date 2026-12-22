import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/gen/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';

class HoldToConfirmButton extends StatefulWidget {
  const HoldToConfirmButton({
    required this.onComplete,
    this.label = 'Tap and hold to confirm',
    this.duration = const Duration(seconds: 1),
    super.key,
  });

  final VoidCallback onComplete;
  final String label;
  final Duration duration;

  @override
  State<HoldToConfirmButton> createState() => _HoldToConfirmButtonState();
}

class _HoldToConfirmButtonState extends State<HoldToConfirmButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          widget.onComplete();
          _controller.reset();
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onLongPressStart(LongPressStartDetails _) {
    _controller.forward(from: 0);
  }

  void _onLongPressEnd(LongPressEndDetails _) {
    if (_controller.status != AnimationStatus.completed) {
      _controller.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.4,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(14)),
        child: GestureDetector(
          onLongPressStart: _onLongPressStart,
          onLongPressEnd: _onLongPressEnd,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: _ArcShapePainter(
                  progress: _controller.value,
                  radius: MediaQuery.sizeOf(context).width,
                  color: AppColors.primary,
                  strokeWidth: 6,
                ),
                child: child,
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Assets.images.logo.image(
                    width: 44,
                    height: 44,
                    color: AppColors.textOnPrimary,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    widget.label,
                    style: const TextStyle(
                      color: AppColors.textOnPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ArcShapePainter extends CustomPainter {
  _ArcShapePainter({
    required this.color,
    required this.progress,
    required this.radius,
    required this.strokeWidth,
  });

  final double progress;
  final double radius;
  final Color color;
  final double strokeWidth;

  Path _cachedPath = Path();

  @override
  void paint(Canvas canvas, Size size) {
    final cordLength = size.width + 4;
    final boundedRadius = radius.clamp((cordLength * 0.5) + 16, 600.0);
    final arcAngle = math.asin((cordLength * 0.5) / boundedRadius) * 2;
    final startAngle = (math.pi * 1.5) - (arcAngle * 0.5);
    final progressAngle = arcAngle * progress;
    final center = Offset((cordLength * 0.5) - 2, boundedRadius + 8);

    final linePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final solidPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: boundedRadius),
      startAngle,
      progressAngle,
      false,
      linePaint,
    );

    _cachedPath = Path()
      ..arcTo(
        Rect.fromCircle(center: center, radius: boundedRadius),
        startAngle,
        arcAngle,
        true,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawShadow(
      _cachedPath.shift(const Offset(0, 1)),
      color.withAlpha(100),
      3,
      true,
    );
    canvas.drawPath(_cachedPath.shift(const Offset(0, 12)), solidPaint);
  }

  @override
  bool hitTest(Offset position) => _cachedPath.contains(position);

  @override
  bool shouldRepaint(covariant _ArcShapePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.radius != radius;
  }
}
