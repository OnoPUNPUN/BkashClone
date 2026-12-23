import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/common/widgets/app_toast.dart';
import '../../../../core/gen/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_lottie_transition_screen.dart';
import '../../../home/presentation/bloc/home_bloc.dart';
import '../../../home/presentation/bloc/home_events.dart';
import '../bloc/send_money_bloc.dart';
import '../bloc/send_money_events.dart';
import '../bloc/send_money_state.dart';
import '../widgets/recipient_card.dart';
import '../widgets/send_money_app_bar.dart';
import '../widgets/send_money_confirm_dialog.dart';
import '../widgets/send_money_success_dialog.dart';

class SendMoneyPinPage extends StatefulWidget {
  const SendMoneyPinPage({super.key});

  @override
  State<SendMoneyPinPage> createState() => _SendMoneyPinPageState();
}

class _SendMoneyPinPageState extends State<SendMoneyPinPage> {
  final _referenceController = TextEditingController();
  final _pinController = TextEditingController();

  @override
  void dispose() {
    _referenceController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  void _submitPin(SendMoneyBloc bloc) {
    final pin = _pinController.text.trim();
    if (pin.length != 5) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter your 5-digit bKash PIN.')),
      );
      return;
    }
    bloc.add(SendMoneyPinSubmitted(pin));
  }

  void _openConfirmDialog(BuildContext context, SendMoneyState state) {
    final bloc = context.read<SendMoneyBloc>();
    final navigator = Navigator.of(context);
    bloc.add(const SendMoneyStatusCleared());

    showDialog<void>(
      context: context,
      builder: (dialogContext) => SendMoneyConfirmDialog(
        state: state,
        onConfirmHoldComplete: () {
          Navigator.of(dialogContext).pop();
          bloc.add(const SendMoneyConfirmed());
          navigator.push(
            MaterialPageRoute<void>(
              builder: (animContext) => AppLottieTransitionScreen(
                assetPath: Assets.animations.sendMoneyAnimation,
                onCompleted: () {
                  Navigator.of(animContext).pop();
                  showDialog<void>(
                    context: context,
                    barrierDismissible: false,
                    builder: (successContext) => BlocProvider.value(
                      value: bloc,
                      child: SendMoneySuccessDialog(
                        onBackToHome: () {
                          context.read<HomeBloc>().add(const HomeStarted());
                          Navigator.of(successContext).pop();
                          context.go('/home');
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SendMoneyBloc, SendMoneyState>(
      listenWhen: (prev, curr) => prev.status != curr.status,
      listener: (context, state) {
        if (state.status == SendMoneyStatus.pinVerified) {
          _openConfirmDialog(context, state);
        } else if (state.status == SendMoneyStatus.failure &&
            state.errorMessage != null) {
          final message = state.errorMessage!;
          context.read<SendMoneyBloc>().add(const SendMoneyStatusCleared());
          if (message == "You don't have enough balance") {
            Navigator.of(context).pop();
          }
          AppToast.error(context, message);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: const SendMoneyAppBar(),
        body: BlocBuilder<SendMoneyBloc, SendMoneyState>(
          builder: (context, state) {
            final recipient = state.selectedRecipient;
            if (recipient == null) return const SizedBox.shrink();

            final bloc = context.read<SendMoneyBloc>();
            final isPinReady = _pinController.text.length == 5;

            return SingleChildScrollView(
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Row(
                            children: [
                              _MetricColumn(
                                label: 'Amount',
                                value: '৳ ${state.amount.toStringAsFixed(2)}',
                              ),
                              _MetricColumn(
                                label: 'Charge',
                                value:
                                    '+ ৳ ${state.effectiveCharge.toStringAsFixed(2)}',
                              ),
                              _MetricColumn(
                                label: 'Total',
                                value: '৳ ${state.total.toStringAsFixed(2)}',
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Reference',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textSecondary,
                                    ),
                              ),
                              Text(
                                '${state.reference.length}/50',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 4, 14, 16),
                          child: TextField(
                            controller: _referenceController,
                            maxLength: 50,
                            onChanged: (value) =>
                                bloc.add(SendMoneyReferenceChanged(value)),
                            decoration: InputDecoration(
                              hintText: 'Tap to add a note',
                              hintStyle: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: AppColors.textHint),
                              counterText: '',
                              filled: false,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                            ),
                          ),
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 16, 10, 16),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.lock_sharp,
                                color: AppColors.primary,
                              ),
                              Expanded(
                                child: TextField(
                                  controller: _pinController,
                                  keyboardType: TextInputType.number,
                                  obscureText: true,
                                  textAlign: TextAlign.center,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(5),
                                  ],
                                  onChanged: (_) => setState(() {}),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 6,
                                    color: AppColors.textPrimary,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: 'Enter PIN',
                                    hintStyle: TextStyle(
                                      fontSize: 16,
                                      letterSpacing: 0,
                                      color: AppColors.textHint,
                                    ),
                                    filled: false,
                                    isDense: true,
                                    contentPadding: EdgeInsets.zero,
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () => _submitPin(bloc),
                                icon: Icon(
                                  Icons.arrow_forward,
                                  size: 30,
                                  color: isPinReady
                                      ? AppColors.primary
                                      : AppColors.textHint,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _MetricColumn extends StatelessWidget {
  const _MetricColumn({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
