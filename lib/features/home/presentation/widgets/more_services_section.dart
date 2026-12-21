import 'package:material_ui/material_ui.dart';

import '../../domain/entities/home_feed.dart';
import 'home_section_card.dart';
import 'home_service_tile.dart';

class MoreServicesSection extends StatelessWidget {
  const MoreServicesSection({
    required this.services,
    this.onServiceTap,
    super.key,
  });

  final List<ServiceItem> services;
  final ValueChanged<ServiceItem>? onServiceTap;

  @override
  Widget build(BuildContext context) {
    return HomeSectionCard(
      title: 'More Services',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
        child: FourColumnServiceRows(
          items: services,
          onItemTap: onServiceTap,
        ),
      ),
    );
  }
}
