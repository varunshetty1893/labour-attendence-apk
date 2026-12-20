import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/summary_card.dart';

/// Screen 09 — Worker Profile.
class WorkerProfileScreen extends StatelessWidget {
  const WorkerProfileScreen({super.key, required this.workerId});

  final String workerId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.workerProfile),
        actions: [
          IconButton(
            tooltip: l10n.actionEdit,
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/workers/$workerId/edit'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.35,
            children: [
              SummaryCard(
                label: l10n.totalEarnings,
                value: MoneyUtils.formatPaise(0),
                icon: Icons.account_balance_wallet_rounded,
                accentColor: AppColors.primary,
              ),
              SummaryCard(
                label: l10n.totalAdvances,
                value: MoneyUtils.formatPaise(0),
                icon: Icons.money_off_rounded,
                accentColor: AppColors.halfDay,
              ),
              SummaryCard(
                label: l10n.amountPaid,
                value: MoneyUtils.formatPaise(0),
                icon: Icons.check_circle_rounded,
                accentColor: AppColors.present,
              ),
              SummaryCard(
                label: l10n.pendingPayments,
                value: MoneyUtils.formatPaise(0),
                icon: Icons.pending_actions_rounded,
                accentColor: AppColors.absent,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: BigButton(
                  label: l10n.recordAdvance,
                  isOutlined: true,
                  onPressed: () => context.push('/payments/advances'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: BigButton(
                  label: l10n.settlePayment,
                  onPressed: () => context.push('/payments/worker/$workerId'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          EmptyState(
            icon: Icons.history_rounded,
            title: l10n.noDataYet,
            message: l10n.comingInNextPhase,
          ),
        ],
      ),
    );
  }
}
