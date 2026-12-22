import 'package:material_ui/material_ui.dart';

import '../../../../core/gen/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/send_money_state.dart';
import 'hold_to_confirm_button.dart';
import 'recipient_card.dart';

class SendMoneyConfirmDialog extends StatelessWidget {
  const SendMoneyConfirmDialog({
    required this.state,
    required this.onConfirmHoldComplete,
    super.key,
  });

  final SendMoneyState state;
  final VoidCallback onConfirmHoldComplete;

  @override
  Widget build(BuildContext context) {
    final recipient = state.selectedRecipient;
    if (recipient == null) return const SizedBox.shrink();

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.84,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
              child: Row(
                children: [
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 18,
                        color: AppColors.primary,
                      ),
                      children: [
                        TextSpan(text: 'Confirm to '),
                        TextSpan(
                          text: 'Send Money',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.close_sharp,
                      color: AppColors.primary,
                      size: 26,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    RecipientCard(
                      recipient: recipient,
                      label: '',
                      showCardBorder: false,
                    ),
                    const Divider(),
                    _SummaryPairRow(
                      leftTitle: 'Total',
                      leftValue: '৳ ${state.total.toStringAsFixed(2)}',
                      rightTitle: 'New Balance',
                      rightValue:
                          '৳ ${state.projectedNewBalance.toStringAsFixed(2)}',
                    ),
                    const Divider(),
                    _SummaryPairRow(
                      leftTitle: 'Reference',
                      leftValue: state.reference.trim().isEmpty
                          ? 'N/A'
                          : state.reference.trim(),
                      rightTitle: '',
                      rightValue: '',
                    ),
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 16,
                      ),
                      child: Row(
                        children: [
                          Assets.images.priyo.image(width: 36, height: 36),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'You can send money free up to 25,000 Tk. monthly by adding Priyo number.',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            HoldToConfirmButton(onComplete: onConfirmHoldComplete),
          ],
        ),
      ),
    );
  }
}

class _SummaryPairRow extends StatelessWidget {
  const _SummaryPairRow({
    required this.leftTitle,
    required this.leftValue,
    required this.rightTitle,
    required this.rightValue,
  });

  final String leftTitle;
  final String leftValue;
  final String rightTitle;
  final String rightValue;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              child: Column(
                children: [
                  Text(
                    leftTitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    leftValue,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              child: Column(
                children: [
                  Text(
                    rightTitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    rightValue,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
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
