import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/app_transaction.dart';

class TransactionDetailsSheet extends StatelessWidget {
  const TransactionDetailsSheet({required this.transaction, super.key});

  final AppTransaction transaction;

  String _formatDateTime(DateTime dt) {
    final local = dt.toLocal();
    final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
    final minute = local.minute.toString().padLeft(2, '0');
    final period = local.hour >= 12 ? 'PM' : 'AM';
    final day = local.day.toString().padLeft(2, '0');
    final month = local.month.toString().padLeft(2, '0');
    final year = local.year;
    return '$hour:$minute $period $month/$day/$year';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  transaction.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          _DetailPairRow(
            leftLabel: 'Account',
            leftValue: transaction.account,
            rightLabel: 'Time',
            rightValue: _formatDateTime(transaction.createdAt),
          ),
          const Divider(),
          _DetailPairRow(
            leftLabel: 'Amount',
            leftValue: '৳${transaction.amount.toStringAsFixed(2)}',
            rightLabel: 'Charge',
            rightValue: '৳${transaction.charge.toStringAsFixed(2)}',
          ),
          const Divider(),
          _DetailPairRow(
            leftLabel: 'Transaction ID',
            leftValue: transaction.transactionId,
            leftTrailing: InkWell(
              onTap: () {
                Clipboard.setData(
                  ClipboardData(text: transaction.transactionId),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Transaction ID copied')),
                );
              },
              child: const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Icon(
                  Icons.copy_outlined,
                  size: 15,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            rightLabel: 'Reference',
            rightValue: transaction.reference,
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Sharing ${transaction.transactionId}...'),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(220, 40),
                shape: const StadiumBorder(),
              ),
              icon: const Icon(Icons.screen_share, size: 18),
              label: const Text('Share'),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailPairRow extends StatelessWidget {
  const _DetailPairRow({
    required this.leftLabel,
    required this.leftValue,
    required this.rightLabel,
    required this.rightValue,
    this.leftTrailing,
  });

  final String leftLabel;
  final String leftValue;
  final String rightLabel;
  final String rightValue;
  final Widget? leftTrailing;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    leftLabel,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          leftValue,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w500),
                        ),
                      ),
                      ?leftTrailing,
                    ],
                  ),
                ],
              ),
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    rightLabel,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    rightValue,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
