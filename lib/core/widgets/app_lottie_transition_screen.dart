import 'dart:async';

import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Full-screen single-color Lottie transition screen reusable across flows.
class AppLottieTransitionScreen extends StatefulWidget {
  const AppLottieTransitionScreen({
    required this.assetPath,
    required this.onCompleted,
    this.backgroundColor = AppColors.surface,
    this.animationSize = 220,
    this.fallbackDuration = const Duration(seconds: 3),
    this.statusText,
    super.key,
  });

  final String assetPath;
  final VoidCallback onCompleted;
  final Color backgroundColor;
  final double animationSize;
  final Duration fallbackDuration;
  final String? statusText;

  @override
  State<AppLottieTransitionScreen> createState() =>
      _AppLottieTransitionScreenState();
}

class _AppLottieTransitionScreenState extends State<AppLottieTransitionScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _fallbackTimer;
  bool _hasCompleted = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _completeOnce();
        }
      });

    _fallbackTimer = Timer(widget.fallbackDuration, _completeOnce);
  }

  void _completeOnce() {
    if (_hasCompleted || !mounted) return;
    _hasCompleted = true;
    _fallbackTimer?.cancel();
    widget.onCompleted();
  }

  @override
  void dispose() {
    _fallbackTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: widget.backgroundColor,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Lottie.asset(
                widget.assetPath,
                controller: _controller,
                width: widget.animationSize,
                height: widget.animationSize,
                fit: BoxFit.contain,
                repeat: false,
                onLoaded: (composition) {
                  _fallbackTimer?.cancel();
                  final duration = composition.duration > Duration.zero
                      ? composition.duration
                      : widget.fallbackDuration;
                  _controller
                    ..duration = duration
                    ..forward(from: 0);
                },
                errorBuilder: (_, _, _) => SizedBox.square(
                  dimension: widget.animationSize * 0.4,
                  child: const CircularProgressIndicator(),
                ),
              ),
              if (widget.statusText != null) ...[
                const SizedBox(height: 16),
                Text(
                  widget.statusText!,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
