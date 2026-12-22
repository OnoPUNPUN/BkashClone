import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/gen/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/send_money_contact.dart';
import '../bloc/send_money_bloc.dart';
import '../bloc/send_money_events.dart';
import '../bloc/send_money_state.dart';
import '../widgets/contacts_list_card.dart';
import '../widgets/send_money_app_bar.dart';
import 'send_money_amount_page.dart';

class SendMoneyPage extends StatefulWidget {
  const SendMoneyPage({super.key});

  @override
  State<SendMoneyPage> createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openAmountPage(SendMoneyContact recipient) {
    final bloc = context.read<SendMoneyBloc>();
    bloc.add(SendMoneyRecipientSelected(recipient));
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: const SendMoneyAmountPage(),
        ),
      ),
    );
  }

  void _submitTypedNumber() {
    final input = _searchController.text.trim();
    if (!RegExp(r'^01\d{9}$').hasMatch(input)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Select a contact or enter an 11-digit number.'),
        ),
      );
      return;
    }

    _openAmountPage(
      SendMoneyContact(
        id: 'typed_$input',
        name: input,
        phone: input,
        avatarPath: Assets.images.user.path,
        group: ContactGroup.allContacts,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const SendMoneyAppBar(),
      body: BlocBuilder<SendMoneyBloc, SendMoneyState>(
        builder: (context, state) {
          if (state.status == SendMoneyStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          final hasValidNumber = RegExp(
            r'^01\d{9}$',
          ).hasMatch(_searchController.text.trim());

          return Column(
            children: [
              Card(
                color: AppColors.surface,
                elevation: 1,
                margin: const EdgeInsets.all(12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(color: AppColors.border, width: 0.6),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 10, 8, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'For',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onChanged: (value) {
                                context.read<SendMoneyBloc>().add(
                                  SendMoneySearchChanged(value),
                                );
                                setState(() {});
                              },
                              decoration: InputDecoration(
                                hintText: 'Enter name or number',
                                hintStyle: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: AppColors.textHint),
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
                            onPressed: _submitTypedNumber,
                            icon: Icon(
                              Icons.arrow_forward,
                              color: hasValidNumber
                                  ? AppColors.primary
                                  : AppColors.textHint,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ContactsListCard(
                  contacts: state.filteredContacts,
                  onContactTap: _openAmountPage,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
