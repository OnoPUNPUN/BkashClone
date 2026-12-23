import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../features/home/presentation/bloc/home_bloc.dart';
import '../../../features/home/presentation/bloc/home_events.dart';
import '../../../features/inbox/presentation/bloc/inbox_bloc.dart';
import '../../../features/inbox/presentation/bloc/inbox_events.dart';
import '../../gen/assets.gen.dart';
import '../../theme/app_colors.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({this.onItemTap, super.key});

  final ValueChanged<String>? onItemTap;

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  bool _isBangla = false;

  void _handleItemTap(BuildContext context, String title) {
    Navigator.of(context).pop();
    switch (title) {
      case 'Home':
        context.read<HomeBloc>().add(const HomeNavTabChanged(0));
        context.go('/home');
      case 'Statements':
        context.read<InboxBloc>().add(const InboxStarted());
        context.read<HomeBloc>().add(const HomeNavTabChanged(3));
        context.go('/home');
      case 'Log out':
        context.go('/login');
      default:
        if (widget.onItemTap != null) {
          widget.onItemTap!(title);
        } else {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text('$title selected')));
        }
    }
  }

  List<_DrawerMenuItem> get _items => [
    _DrawerMenuItem(
      title: 'Home',
      assetPath: Assets.images.home.path,
      tintPrimary: true,
    ),
    _DrawerMenuItem(
      title: 'Statements',
      assetPath: Assets.images.statements.path,
    ),
    _DrawerMenuItem(
      title: 'Limits',
      assetPath: Assets.images.warning.path,
      tintPrimary: true,
    ),
    _DrawerMenuItem(
      title: 'Coupons',
      assetPath: Assets.images.priceTag.path,
      tintPrimary: true,
    ),
    _DrawerMenuItem(
      title: 'Information Update',
      assetPath: Assets.images.info.path,
    ),
    _DrawerMenuItem(
      title: 'Nominee Update',
      assetPath: Assets.images.nominee.path,
      tintPrimary: true,
    ),
    _DrawerMenuItem(
      title: 'Refer bKash App',
      assetPath: Assets.images.refer1.path,
      tintPrimary: true,
    ),
    _DrawerMenuItem(
      title: 'bKash Map',
      assetPath: Assets.images.location.path,
      tintPrimary: true,
    ),
    _DrawerMenuItem(
      title: 'Discover bKash',
      assetPath: Assets.images.discover.path,
      tintPrimary: true,
    ),
    _DrawerMenuItem(
      title: 'Settings',
      assetPath: Assets.images.settings.path,
      tintPrimary: true,
    ),
    _DrawerMenuItem(
      title: 'Auto Pay',
      assetPath: Assets.images.autoPay.path,
    ),
    _DrawerMenuItem(
      title: 'Support',
      assetPath: Assets.images.support.path,
      tintPrimary: true,
    ),
    _DrawerMenuItem(
      title: 'Log out',
      assetPath: Assets.images.exit.path,
      tintPrimary: true,
      isAccent: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final items = _items;

    return Drawer(
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(16)),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 25,
                      ),
                      children: [
                        TextSpan(
                          text: 'bKash',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        TextSpan(
                          text: ' Menu',
                          style: TextStyle(fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  OutlinedButton(
                    onPressed: () => setState(() => _isBangla = !_isBangla),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(84, 30),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      shape: const StadiumBorder(),
                      side: const BorderSide(color: AppColors.primary),
                    ),
                    child: Text(
                      _isBangla ? 'English' : 'বাংলা',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            for (int i = 0; i < items.length; i++) ...[
              _DrawerTile(
                item: items[i],
                onTap: () => _handleItemTap(context, items[i].title),
              ),
              if (i < items.length - 1) const Divider(height: 1),
            ],
          ],
        ),
      ),
    );
  }
}

class _DrawerMenuItem {
  const _DrawerMenuItem({
    required this.title,
    required this.assetPath,
    this.tintPrimary = false,
    this.isAccent = false,
  });

  final String title;
  final String assetPath;
  final bool tintPrimary;
  final bool isAccent;
}

class _DrawerTile extends StatelessWidget {
  const _DrawerTile({required this.item, required this.onTap});

  final _DrawerMenuItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child: Row(
          children: [
            SizedBox(
              width: 34,
              height: 30,
              child: Center(
                child: Image.asset(
                  item.assetPath,
                  width: item.tintPrimary ? 24 : 32,
                  height: item.tintPrimary ? 24 : 30,
                  color: item.tintPrimary ? AppColors.primary : null,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                item.title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: item.isAccent ? 15 : 14,
                  fontWeight: FontWeight.w700,
                  color: item.isAccent
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
