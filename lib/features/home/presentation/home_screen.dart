import 'package:flutter/material.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/summary_card.dart';
import '../../../core/widgets/sync_status_banner.dart';
import '../../../core/sync/sync_status_provider.dart';

/// Screen 05 — Home Dashboard (wired to live Drift worker & site counts).
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final syncInfo = ref.watch(syncStatusProvider);
    final workersCount = ref
            .watch(workersStreamProvider)
            .valueOrNull
            ?.where((w) => w.isActive)
            .length ??
        0;
    final activeSitesCount = ref
            .watch(workSitesStreamProvider)
            .valueOrNull
            ?.where((s) => s.status == 'active')
            .length ??
        0;
    final todayRecords =
        ref.watch(attendanceForSelectedDateProvider).valueOrNull ?? const [];
    final presentCount = todayRecords
        .where((r) => r.dayStatus == 'present' || r.dayStatus == 'one_and_half')
        .length;
    final halfDayCount =
        todayRecords.where((r) => r.dayStatus == 'half_day').length;
    final absentCount =
        todayRecords.where((r) => r.dayStatus == 'absent').length;
    final todaysWages =
        todayRecords.fold<int>(0, (s, r) => s + r.totalWorkerEarningPaise);
    final todaysCommission =
        todayRecords.fold<int>(0, (s, r) => s + r.totalCommissionPaise);

    final now = DateTime.now();
    final localeCode = Localizations.localeOf(context).languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.appName),
            Text(
              '${AppDateUtils.formatDisplay(now)} · ${AppDateUtils.formatDayName(now, locale: localeCode)}',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: l10n.settingsTitle,
            icon: const Icon(Icons.settings_outlined, size: 28),
            onPressed: () => context.push(AppRoutes.settings),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SyncStatusBanner(
              info: syncInfo,
              onTap: () => context.push(AppRoutes.settings),
            ),
            const SizedBox(height: 16),
            BigButton(
              label: l10n.markTodaysAttendance,
              icon: Icons.fact_check_rounded,
              backgroundColor: AppColors.present,
              onPressed: () => context.go(AppRoutes.attendance),
            ),
            const SizedBox(height: 10),
            BigButton(
              label: l10n.addNewWorkSite,
              icon: Icons.add_home_work_rounded,
              backgroundColor: AppColors.primary,
              onPressed: () => context.push(AppRoutes.addWorkSite),
            ),
            const SizedBox(height: 18),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.25,
              children: [
                SummaryCard(
                  label: l10n.totalWorkers,
                  value: '$workersCount',
                  icon: Icons.groups_rounded,
                  accentColor: AppColors.primary,
                  onTap: () => context.go(AppRoutes.workers),
                ),
                SummaryCard(
                  label: l10n.activeWorkSites,
                  value: '$activeSitesCount',
                  icon: Icons.home_work_rounded,
                  accentColor: AppColors.primary,
                  onTap: () => context.push(AppRoutes.workSites),
                ),
                SummaryCard(
                  label: l10n.presentWorkers,
                  value: '$presentCount',
                  icon: Icons.check_circle_rounded,
                  accentColor: AppColors.present,
                  backgroundTint: AppColors.presentLight,
                  onTap: () => context.push(AppRoutes.centralRegister),
                ),
                SummaryCard(
                  label: l10n.halfDayWorkers,
                  value: '$halfDayCount',
                  icon: Icons.timelapse_rounded,
                  accentColor: AppColors.halfDay,
                  backgroundTint: AppColors.halfDayLight,
                  onTap: () => context.push(AppRoutes.centralRegister),
                ),
                SummaryCard(
                  label: l10n.absentWorkers,
                  value: '$absentCount',
                  icon: Icons.cancel_rounded,
                  accentColor: AppColors.absent,
                  backgroundTint: AppColors.absentLight,
                  onTap: () => context.push(AppRoutes.centralRegister),
                ),
                SummaryCard(
                  label: l10n.todaysWages,
                  value: MoneyUtils.formatPaise(todaysWages),
                  icon: Icons.account_balance_wallet_rounded,
                  accentColor: AppColors.textPrimary,
                  onTap: () => context.push(AppRoutes.dailySummary),
                ),
                SummaryCard(
                  label: l10n.todaysCommission,
                  value: MoneyUtils.formatPaise(todaysCommission),
                  icon: Icons.trending_up_rounded,
                  accentColor: AppColors.present,
                  onTap: () => context.push(AppRoutes.commissionReport),
                ),
                SummaryCard(
                  label: l10n.pendingPayments,
                  value: MoneyUtils.formatPaise(0),
                  icon: Icons.pending_actions_rounded,
                  accentColor: AppColors.halfDay,
                  onTap: () => context.go(AppRoutes.payments),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _ShortcutTile(
              icon: Icons.today_rounded,
              title: l10n.viewTodaysWork,
              onTap: () => context.push(AppRoutes.dailySummary),
            ),
            const SizedBox(height: 8),
            _ShortcutTile(
              icon: Icons.payments_rounded,
              title: l10n.weeklySettlement,
              onTap: () => context.go(AppRoutes.payments),
            ),
            const SizedBox(height: 8),
            _ShortcutTile(
              icon: Icons.history_rounded,
              title: l10n.previousRecords,
              onTap: () => context.push(AppRoutes.centralRegister),
            ),
            const SizedBox(height: 8),
            _ShortcutTile(
              icon: Icons.person_add_rounded,
              title: l10n.addWorker,
              onTap: () => context.push(AppRoutes.addWorker),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShortcutTile extends StatelessWidget {
  const _ShortcutTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        minTileHeight: 56,
        leading: Icon(icon, color: AppColors.primary, size: 26),
        title: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}
