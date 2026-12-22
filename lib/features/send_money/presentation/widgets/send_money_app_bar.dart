import 'package:material_ui/material_ui.dart';

import '../../../../core/gen/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';

class SendMoneyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SendMoneyAppBar({this.title = 'Send Money', super.key});

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primary,
      centerTitle: true,
      title: Text(
        title,
        style: Theme.of(context).appBarTheme.titleTextStyle,
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 14),
          child: Assets.images.logo.image(width: 30, height: 30),
        ),
      ],
    );
  }
}
