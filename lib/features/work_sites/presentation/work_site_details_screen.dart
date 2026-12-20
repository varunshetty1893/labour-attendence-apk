import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/summary_card.dart';
import '../../../core/utils/money_utils.dart';

/// Screen 14 — Work-Site Details (wired to Drift).
class WorkSiteDetailsScreen extends ConsumerWidget {
  const WorkSiteDetailsScreen({super.key, required this.siteId});

  final String siteId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final sites = ref.watch(workSitesStreamProvider).valueOrNull ?? const [];
    final site = sites.where((s) => s.id == siteId).firstOrNull;
    final workers = ref.watch(workersStreamProvider).valueOrNull ?? const [];
    final assignments = (ref.watch(assignmentsForSelectedDateProvider).valueOrNull ??
            const [])
        .where((a) => a.workSiteId == siteId)
        .toList();
    final allocations = (ref.watch(allocationsForSelectedDateProvider).valueOrNull ??
            const [])
        .where((a) => a.workSiteId == siteId)
        .toList();

    final siteWages =
        allocations.fold<int>(0, (s, a) => s + a.workerEarningPaise);
    final siteComm =
        allocations.fold<int>(0, (s, a) => s + a.commissionPaise);

    final isActive = site?.status == 'active';

    return Scaffold(
      appBar: AppBar(
        title: Text(site?.siteName ?? l10n.workSiteDetails),
        actions: [
          if (site != null)
            TextButton(
              onPressed: () async {
                const uuid = Uuid();
                await ref
                    .read(paintTrackRepositoryProvider)
                    .updateWorkSiteStatus(
                      siteId: site.id,
                      contractorId: ref.read(activeContractorIdProvider),
                      newStatus: isActive ? 'completed' : 'active',
                      mutationId: uuid.v4(),
                    );
              },
              child: Text(isActive ? l10n.markCompleted : l10n.markActive),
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
                label: l10n.todaysWages,
                value: MoneyUtils.formatPaise(siteWages),
                icon: Icons.account_balance_wallet_rounded,
              ),
              SummaryCard(
                label: l10n.todaysCommission,
                value: MoneyUtils.formatPaise(siteComm),
                icon: Icons.trending_up_rounded,
                accentColor: AppColors.present,
              ),
            ],
          ),
          const SizedBox(height: 14),
          BigButton(
            label: l10n.assignWorkers,
            icon: Icons.group_add_rounded,
            onPressed: () => context.push('/work-sites/$siteId/assign'),
          ),
          const SizedBox(height: 10),
          BigButton(
            label: l10n.markTodaysAttendance,
            icon: Icons.fact_check_rounded,
            backgroundColor: AppColors.present,
            onPressed: () => context.push('/attendance/site/$siteId'),
          ),
          const SizedBox(height: 20),
          if (assignments.isEmpty)
            EmptyState(
              icon: Icons.group_add_rounded,
              title: l10n.noDataYet,
              message: l10n.assignWorkers,
            )
          else
            ...assignments.map((a) {
              final w = workers.where((wr) => wr.id == a.workerId).firstOrNull;
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(
                    w?.fullName ?? a.workerId,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(a.shiftSlot.replaceAll('_', ' ').toUpperCase()),
                ),
              );
            }),
        ],
      ),
    );
  }
}
