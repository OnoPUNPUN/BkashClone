import 'package:material_ui/material_ui.dart';

import '../../../../core/gen/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';
import 'balance_button.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    required this.userName,
    required this.avatarPath,
    required this.balance,
    this.onRewardTap,
    this.onLogoTap,
    super.key,
  });

  final String userName;
  final String avatarPath;
  final double balance;
  final VoidCallback? onRewardTap;
  final VoidCallback? onLogoTap;

  @override
  Size get preferredSize => const Size.fromHeight(82);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.headerPink,
      toolbarHeight: 82,
      automaticallyImplyLeading: false,
      titleSpacing: 14,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
      ),
      title: Row(
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(avatarPath),
            radius: 21,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  userName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textOnPrimary,
                    fontSize: 13,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 6),
                BalanceButton(balance: balance),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: onRewardTap,
          icon: Assets.images.reward2.image(width: 26, height: 26),
          tooltip: 'Rewards',
        ),
        IconButton(
          onPressed: onLogoTap,
          icon: Assets.images.logo.image(width: 28, height: 28),
          tooltip: 'Menu',
        ),
        const SizedBox(width: 4),
      ],
    );
  }
}
