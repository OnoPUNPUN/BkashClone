import 'package:material_ui/material_ui.dart';

import '../../../../core/gen/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';

class BalanceButton extends StatefulWidget {
  const BalanceButton({required this.balance, super.key});

  final double balance;

  @override
  State<BalanceButton> createState() => _BalanceButtonState();
}

class _BalanceButtonState extends State<BalanceButton> {
  bool _showBalance = false;
  bool _showPrompt = true;
  bool _isAnimating = false;

  Future<void> _revealBalance() async {
    if (_isAnimating) return;
    setState(() {
      _isAnimating = true;
      _showPrompt = false;
    });

    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _showBalance = true);

    await Future<void>.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    setState(() => _showBalance = false);

    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;
    setState(() => _isAnimating = false);

    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => _showPrompt = true);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _revealBalance,
      borderRadius: BorderRadius.circular(25),
      child: Container(
        width: 158,
        height: 28,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedOpacity(
              opacity: _showBalance ? 1 : 0,
              duration: const Duration(milliseconds: 450),
              child: Text(
                '৳ ${widget.balance.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            AnimatedOpacity(
              opacity: _showPrompt ? 1 : 0,
              duration: const Duration(milliseconds: 300),
              child: const Text(
                'Tap for Balance',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
            ),
            AnimatedPositioned(
              left: _isAnimating ? 132 : 5,
              curve: Curves.fastOutSlowIn,
              duration: const Duration(milliseconds: 900),
              child: Container(
                width: 20,
                height: 20,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Assets.images.tk.image(
                  width: 10,
                  height: 10,
                  color: AppColors.textOnPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
