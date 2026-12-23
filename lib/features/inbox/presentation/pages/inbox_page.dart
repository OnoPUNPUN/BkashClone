import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/common/widgets/app_drawer.dart';
import '../../../../core/gen/assets.gen.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/app_transaction.dart';
import '../bloc/inbox_bloc.dart';
import '../bloc/inbox_events.dart';
import '../bloc/inbox_state.dart';
import '../widgets/transaction_details_sheet.dart';
import '../widgets/transaction_list_tile.dart';

class InboxAppBar extends StatelessWidget implements PreferredSizeWidget {
  const InboxAppBar({this.onMenuTap, super.key});

  final VoidCallback? onMenuTap;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primary,
      centerTitle: true,
      automaticallyImplyLeading: false,
      title: const Text('Inbox'),
      actions: [
        IconButton(
          onPressed: onMenuTap,
          icon: Assets.images.logo.image(width: 28, height: 28),
          tooltip: 'Menu',
        ),
      ],
    );
  }
}

class InboxPage extends StatefulWidget {
  const InboxPage({required this.onBackToHome, super.key});

  final VoidCallback onBackToHome;

  @override
  State<InboxPage> createState() => _InboxPageState();
}

class _InboxPageState extends State<InboxPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      endDrawer: const AppDrawer(),
      appBar: InboxAppBar(
        onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(),
      ),
      body: InboxBody(onBackToHome: widget.onBackToHome),
    );
  }
}

class InboxBody extends StatefulWidget {
  const InboxBody({required this.onBackToHome, super.key});

  final VoidCallback onBackToHome;

  @override
  State<InboxBody> createState() => _InboxBodyState();
}

class _InboxBodyState extends State<InboxBody> {
  @override
  void initState() {
    super.initState();
    context.read<InboxBloc>().add(const InboxStarted());
  }

  void _openDetails(BuildContext context, AppTransaction transaction) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
      ),
      builder: (_) => TransactionDetailsSheet(transaction: transaction),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(14, 14, 14, 0),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(6),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 4,
                ),
              ],
            ),
            child: const TabBar(
              indicatorColor: AppColors.primary,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textSecondary,
              indicatorSize: TabBarIndicatorSize.tab,
              labelStyle: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              tabs: [
                Tab(text: 'Transactions'),
                Tab(text: 'Notifications'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _TransactionsTab(
                  onTap: (tx) => _openDetails(context, tx),
                ),
                _NotificationsTab(onBackToHome: widget.onBackToHome),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionsTab extends StatelessWidget {
  const _TransactionsTab({required this.onTap});

  final ValueChanged<AppTransaction> onTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InboxBloc, InboxState>(
      builder: (context, state) {
        return switch (state) {
          InboxInitial() || InboxLoading() => const Center(
            child: CircularProgressIndicator(),
          ),
          InboxError(:final message) => Center(child: Text(message)),
          InboxLoaded(:final transactions) =>
            transactions.isEmpty
                ? Center(
                    child: Text(
                      'No transactions yet.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 96),
                    itemCount: transactions.length,
                    itemBuilder: (context, index) {
                      final tx = transactions[index];
                      return TransactionListTile(
                        transaction: tx,
                        onTap: () => onTap(tx),
                      );
                    },
                  ),
        };
      },
    );
  }
}

class _NotificationsTab extends StatelessWidget {
  const _NotificationsTab({required this.onBackToHome});

  final VoidCallback onBackToHome;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "You don't have any notification yet",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: onBackToHome,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.textOnPrimary,
                minimumSize: const Size(160, 42),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
