import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/common/widgets/app_toast.dart';
import '../../../../core/gen/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/transaction_charge_calculator.dart';
import '../../../../core/widgets/app_bottom_action_bar.dart';
import '../bloc/send_money_bloc.dart';
import '../bloc/send_money_events.dart';
import '../bloc/send_money_state.dart';
import '../widgets/purpose_selector_card.dart';
import '../widgets/recipient_card.dart';
import '../widgets/send_money_app_bar.dart';
import 'send_money_pin_page.dart';

class SendMoneyAmountPage extends StatefulWidget {
  const SendMoneyAmountPage({super.key});

  @override
  State<SendMoneyAmountPage> createState() => _SendMoneyAmountPageState();
}

class _SendMoneyAmountPageState extends State<SendMoneyAmountPage> {
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _proceed(SendMoneyState state) {
    if (state.amount > state.availableBalance) {
      AppToast.error(context, "You don't have enough balance");
      return;
    }
    if (state.amount < TransactionChargeCalculator.minSendMoneyAmount) {
      AppToast.error(context, 'Send money minimum amount is 100 Tk');
      return;
    }

    final bloc = context.read<SendMoneyBloc>();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: const SendMoneyPinPage(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      appBar: const SendMoneyAppBar(),
      body: BlocBuilder<SendMoneyBloc, SendMoneyState>(
        builder: (context, state) {
          final recipient = state.selectedRecipient;
          if (recipient == null) return const SizedBox.shrink();

          final bloc = context.read<SendMoneyBloc>();

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      RecipientCard(recipient: recipient),
                      const SizedBox(height: 8),
                      Card(
                        color: AppColors.surface,
                        elevation: 1,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: const BorderSide(
                            color: AppColors.border,
                            width: 0.6,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Amount',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textSecondary,
                                    ),
                              ),
                              const SizedBox(height: 10),
                              TextField(
                                controller: _amountController,
                                autofocus: true,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                ),
                                decoration: const InputDecoration(
                                  hintText: '৳0',
                                  hintStyle: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textHint,
                                  ),
                                  filled: false,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                ),
                                onChanged: (value) {
                                  final parsed = double.tryParse(value) ?? 0.0;
                                  bloc.add(SendMoneyAmountChanged(parsed));
                                },
                              ),
                              const SizedBox(height: 10),
                              Center(
                                child: Text(
                                  'Available balance: ৳${state.availableBalance.toStringAsFixed(2)}',
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textSecondary,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      PurposeSelectorCard(
                        purposes: state.purposes,
                        selectedPurposeId: state.selectedPurposeId,
                        onSelect: (id) =>
                            bloc.add(SendMoneyPurposeSelected(id)),
                      ),
                      const SizedBox(height: 8),
                      Card(
                        color: AppColors.surface,
                        elevation: 1,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: const BorderSide(
                            color: AppColors.border,
                            width: 0.6,
                          ),
                        ),
                        child: InkWell(
                          onTap: () => bloc.add(const SendMoneyPriyoToggled()),
                          borderRadius: BorderRadius.circular(8),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            child: Row(
                              children: [
                                Assets.images.priyo.image(
                                  width: 36,
                                  height: 36,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    'Add this number to my Priyo list',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.w500),
                                  ),
                                ),
                                if (state.isPriyoAdded)
                                  const Icon(
                                    Icons.check_circle,
                                    color: AppColors.primary,
                                    size: 20,
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              AppBottomActionBar(
                label: 'Proceed',
                enabled: state.isAmountWithinBalance,
                onPressed: () => _proceed(state),
              ),
            ],
          );
        },
      ),
    );
  }
}
