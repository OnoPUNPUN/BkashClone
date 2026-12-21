import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/home_feed.dart';

class HomeServiceTile extends StatelessWidget {
  const HomeServiceTile({
    required this.item,
    this.onTap,
    this.width,
    this.iconWidth = 56,
    this.iconHeight = 48,
    this.maxLines = 2,
    super.key,
  });

  final ServiceItem item;
  final VoidCallback? onTap;
  final double? width;
  final double iconWidth;
  final double iconHeight;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          item.assetPath,
          width: iconWidth,
          height: iconHeight,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 4),
        Text(
          item.title,
          textAlign: TextAlign.center,
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
            fontSize: 11,
            height: 1.15,
          ),
        ),
      ],
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: width != null
          ? SizedBox(width: width, child: content)
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              child: content,
            ),
    );
  }
}

class FourColumnServiceRows extends StatelessWidget {
  const FourColumnServiceRows({
    required this.items,
    this.onItemTap,
    super.key,
  });

  final List<ServiceItem> items;
  final ValueChanged<ServiceItem>? onItemTap;

  @override
  Widget build(BuildContext context) {
    final rowCount = (items.length / 4).ceil();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(rowCount, (rowIndex) {
        final start = rowIndex * 4;
        return Padding(
          padding: EdgeInsets.only(top: rowIndex == 0 ? 0 : 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(4, (colIndex) {
              final itemIndex = start + colIndex;
              if (itemIndex >= items.length) {
                return const Expanded(child: SizedBox.shrink());
              }
              final item = items[itemIndex];
              return Expanded(
                child: HomeServiceTile(
                  item: item,
                  onTap: () => onItemTap?.call(item),
                ),
              );
            }),
          ),
        );
      }),
    );
  }
}
