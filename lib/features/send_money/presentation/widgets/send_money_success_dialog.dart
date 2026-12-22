import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/gen/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/send_money_receipt.dart';
import '../bloc/send_money_bloc.dart';
import '../bloc/send_money_state.dart';
import 'recipient_card.dart';

class SendMoneySuccessDialog extends StatelessWidget {
  const SendMoneySuccessDialog({required this.onBackToHome, super.key});

  final VoidCallback onBackToHome;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.84,
        child: BlocBuilder<SendMoneyBloc, SendMoneyState>(
          builder: (context, state) {
            if (state.status == SendMoneyStatus.submitting ||
                state.receipt == null) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Assets.images.loading.image(
                      width: 96,
                      height: 96,
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Processing...',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            }

            return _ReceiptContent(
              receipt: state.receipt!,
              onBackToHome: onBackToHome,
            );
          },
        ),
      ),
    );
  }
}

class _ReceiptContent extends StatelessWidget {
  const _ReceiptContent({
    required this.receipt,
    required this.onBackToHome,
  });

  final SendMoneyReceipt receipt;
  final VoidCallback onBackToHome;

  String _formatTimestamp(DateTime dt) {
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'pm' : 'am';
    final day = dt.day.toString().padLeft(2, '0');
    final month = dt.month.toString().padLeft(2, '0');
    final year = (dt.year % 100).toString().padLeft(2, '0');
    return '$hour:$minute$period $day/$month/$year';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 22, 16, 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: const TextSpan(
                                style: TextStyle(
                                  fontSize: 18,
                                  color: AppColors.primary,
                                ),
                                children: [
                                  TextSpan(text: 'Your '),
                                  TextSpan(
                                    text: 'Send Money ',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(text: 'is'),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Successful!',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.success,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Assets.images.success.image(width: 32, height: 32),
                    ],
                  ),
                ),
                RecipientCard(
                  recipient: receipt.recipient,
                  label: '',
                  showCardBorder: false,
                ),
                const Divider(),
                _ReceiptPairRow(
                  leftTitle: 'Time',
                  leftValue: _formatTimestamp(receipt.timestamp),
                  rightTitle: 'Transaction ID',
                  rightValue: receipt.transactionId,
                ),
                const Divider(),
                _ReceiptPairRow(
                  leftTitle: 'Total',
                  leftValue: '৳${receipt.total.toStringAsFixed(2)}',
                  rightTitle: 'New Balance',
                  rightValue: '৳${receipt.newBalance.toStringAsFixed(2)}',
                ),
                const Divider(),
                _ReceiptPairRow(
                  leftTitle: 'Reference',
                  leftValue: receipt.reference,
                  rightTitle: '',
                  rightValue: '',
                ),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Calling ${receipt.recipient.phone}...'),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(110, 36),
                      shape: const StadiumBorder(),
                    ),
                    icon: const Icon(Icons.phone_forwarded_sharp, size: 18),
                    label: const Text('Call'),
                  ),
                ),
              ],
            ),
          ),
        ),
        Material(
          color: AppColors.primary,
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(14),
          ),
          child: InkWell(
            onTap: onBackToHome,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(14),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Back to Home',
                      style: TextStyle(
                        color: AppColors.textOnPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward,
                    color: AppColors.textOnPrimary,
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ReceiptPairRow extends StatelessWidget {
  const _ReceiptPairRow({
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
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              child: Column(
                children: [
                  Text(leftTitle, style: Theme.of(context).textTheme.bodySmall),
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
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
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
