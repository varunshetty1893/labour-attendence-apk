import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/summary_card.dart';

/// Screen 09 — Worker Profile (wired to Drift).
class WorkerProfileScreen extends ConsumerWidget {
  const WorkerProfileScreen({super.key, required this.workerId});

  final String workerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final repo = ref.watch(paintTrackRepositoryProvider);
    final contractorId = ref.watch(activeContractorIdProvider);
    final workers = ref.watch(workersStreamProvider).valueOrNull ?? const [];
    final worker = workers.where((w) => w.id == workerId).firstOrNull;
    final advances = (ref.watch(advancesStreamProvider).valueOrNull ?? const [])
        .where((a) => a.workerId == workerId)
        .toList();
    final payments = (ref.watch(paymentsStreamProvider).valueOrNull ?? const [])
        .where((p) => p.workerId == workerId)
        .toList();

    final totalAdvances =
        advances.fold<int>(0, (s, a) => s + a.amountPaise);
    final totalPaid = payments.fold<int>(0, (s, p) => s + p.amountPaise);

    Future<void> handleSafeDelete() async {
      final hasHistory = await repo.workerHasHistory(contractorId, workerId);
      if (!context.mounted) return;
      final confirmed = await showConfirmDialog(
        context,
        title: l10n.deleteWorker,
        message: hasHistory
            ? l10n.deleteWorkerHasHistory
            : l10n.deleteWorkerConfirm,
        confirmLabel: hasHistory ? l10n.markInactive : l10n.deleteWorker,
        isDestructive: true,
      );
      if (!confirmed || !context.mounted) return;

      const uuid = Uuid();
      await repo.archiveWorkerSafely(
        contractorId: contractorId,
        workerId: workerId,
        mutationId: uuid.v4(),
        auditId: uuid.v4(),
        reason: hasHistory
            ? 'Archived worker with history'
            : 'Removed unused worker',
      );
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.workerRemoved)),
      );
      context.pop();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(worker?.fullName ?? l10n.workerProfile),
        actions: [
          IconButton(
            tooltip: l10n.actionEdit,
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/workers/$workerId/edit'),
          ),
          if (worker?.isActive == true)
            IconButton(
              tooltip: l10n.deleteWorker,
              icon: const Icon(Icons.delete_outline_rounded, color: AppColors.absent),
              onPressed: handleSafeDelete,
            ),
        ],
      ),
      body: StreamBuilder(
        stream: repo.watchWorkerAttendance(contractorId, workerId),
        builder: (context, snapshot) {
          final records = snapshot.data ?? const [];
          final totalEarnings = records.fold<int>(
            0,
            (s, r) => s + r.totalWorkerEarningPaise,
          );
          final pending =
              (totalEarnings - totalAdvances - totalPaid).clamp(0, totalEarnings);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (worker != null)
                Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(
                      '${worker.workerCode} · ${worker.workerType == 'painter' ? l10n.workerTypePainter : l10n.workerTypeHelper}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${l10n.customerRate}: ${MoneyUtils.formatPaise(worker.customerRatePaise)}  |  ${l10n.workerRate}: ${MoneyUtils.formatPaise(worker.workerRatePaise)}',
                    ),
                  ),
                ),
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
                    value: MoneyUtils.formatPaise(totalEarnings),
                    icon: Icons.account_balance_wallet_rounded,
                    accentColor: AppColors.primary,
                  ),
                  SummaryCard(
                    label: l10n.totalAdvances,
                    value: MoneyUtils.formatPaise(totalAdvances),
                    icon: Icons.money_off_rounded,
                    accentColor: AppColors.halfDay,
                  ),
                  SummaryCard(
                    label: l10n.amountPaid,
                    value: MoneyUtils.formatPaise(totalPaid),
                    icon: Icons.check_circle_rounded,
                    accentColor: AppColors.present,
                  ),
                  SummaryCard(
                    label: l10n.pendingPayments,
                    value: MoneyUtils.formatPaise(pending),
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
                      onPressed: () =>
                          context.push('/payments/worker/$workerId'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (records.isEmpty)
                EmptyState(
                  icon: Icons.history_rounded,
                  title: l10n.noDataYet,
                  message: l10n.markTodaysAttendance,
                )
              else
                ...records.map(
                  (r) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      title: Text(r.workDate),
                      subtitle: Text(r.dayStatus.replaceAll('_', ' ').toUpperCase()),
                      trailing: Text(
                        MoneyUtils.formatPaise(r.totalWorkerEarningPaise),
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
