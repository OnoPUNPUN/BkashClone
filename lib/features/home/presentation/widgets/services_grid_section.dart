import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/home_feed.dart';
import 'home_service_tile.dart';

class ServicesGridSection extends StatelessWidget {
  const ServicesGridSection({
    required this.primaryServices,
    required this.extraServices,
    required this.isExpanded,
    required this.onToggleExpand,
    this.onServiceTap,
    super.key,
  });

  final List<ServiceItem> primaryServices;
  final List<ServiceItem> extraServices;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final ValueChanged<ServiceItem>? onServiceTap;

  @override
  Widget build(BuildContext context) {
    final visibleServices = isExpanded
        ? [...primaryServices, ...extraServices]
        : primaryServices;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
        boxShadow: [
          BoxShadow(
            color: AppColors.border.withValues(alpha: 0.7),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(6, 12, 6, isExpanded ? 54 : 10),
            child: FourColumnServiceRows(
              items: visibleServices,
              onItemTap: onServiceTap,
            ),
          ),
          if (!isExpanded)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 82,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(12),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      stops: const [0.3, 1.0],
                      colors: [
                        AppColors.surface,
                        AppColors.surface.withValues(alpha: 0.1),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          Positioned(
            bottom: isExpanded ? 14 : 18,
            child: _ExpandToggleButton(
              isExpanded: isExpanded,
              onTap: onToggleExpand,
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpandToggleButton extends StatelessWidget {
  const _ExpandToggleButton({
    required this.isExpanded,
    required this.onTap,
  });

  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      elevation: 3,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(100),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(100),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isExpanded ? 'Close' : 'See More',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 2),
              Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: AppColors.primary,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
