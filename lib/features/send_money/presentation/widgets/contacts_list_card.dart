import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/send_money_contact.dart';

class ContactsListCard extends StatelessWidget {
  const ContactsListCard({
    required this.contacts,
    required this.onContactTap,
    super.key,
  });

  final List<SendMoneyContact> contacts;
  final ValueChanged<SendMoneyContact> onContactTap;

  @override
  Widget build(BuildContext context) {
    if (contacts.isEmpty) {
      return Card(
        color: AppColors.surface,
        elevation: 1,
        margin: const EdgeInsets.symmetric(horizontal: 12),
        child: Center(
          child: Text(
            'No matching contacts',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
      );
    }

    final grouped = <ContactGroup, List<SendMoneyContact>>{};
    for (final contact in contacts) {
      grouped.putIfAbsent(contact.group, () => []).add(contact);
    }

    final entries = <_ContactRowEntry>[];
    const groupTitles = {
      ContactGroup.myAccount: 'My account',
      ContactGroup.recents: 'Recents',
      ContactGroup.allContacts: 'All contacts',
    };

    for (final group in ContactGroup.values) {
      final items = grouped[group];
      if (items == null || items.isEmpty) continue;
      entries.add(_ContactRowEntry.header(groupTitles[group]!));
      for (final item in items) {
        entries.add(_ContactRowEntry.contact(item));
      }
    }

    return Card(
      color: AppColors.surface,
      elevation: 1,
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: AppColors.border, width: 0.6),
      ),
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: entries.length,
        itemBuilder: (context, index) {
          final entry = entries[index];
          if (entry.header != null) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
              child: Text(
                entry.header!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                ),
              ),
            );
          }

          final contact = entry.contact!;
          return InkWell(
            onTap: () => onContactTap(contact),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.surfaceVariant,
                    backgroundImage: AssetImage(contact.avatarPath),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          contact.name,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          contact.phone,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ContactRowEntry {
  const _ContactRowEntry.header(this.header) : contact = null;
  const _ContactRowEntry.contact(this.contact) : header = null;

  final String? header;
  final SendMoneyContact? contact;
}
