import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/summary_card.dart';

/// Screen 19 — Daily Attendance Summary (wired to Drift).
class DailySummaryScreen extends ConsumerWidget {
  const DailySummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final selectedDate = ref.watch(selectedAttendanceDateProvider);
    final records =
        ref.watch(attendanceForSelectedDateProvider).valueOrNull ?? const [];

    final presentCount = records
        .where((r) => r.dayStatus == 'present' || r.dayStatus == 'one_and_half')
        .length;
    final halfCount =
        records.where((r) => r.dayStatus == 'half_day').length;
    final absentCount =
        records.where((r) => r.dayStatus == 'absent').length;
    final totalWages =
        records.fold<int>(0, (s, r) => s + r.totalWorkerEarningPaise);
    final totalComm =
        records.fold<int>(0, (s, r) => s + r.totalCommissionPaise);
    final totalCharge =
        records.fold<int>(0, (s, r) => s + r.totalCustomerChargePaise);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.dailySummary),
            Text(
              AppDateUtils.formatDisplay(selectedDate),
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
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
            childAspectRatio: 1.25,
            children: [
              SummaryCard(
                label: l10n.presentWorkers,
                value: '$presentCount',
                icon: Icons.check_circle_rounded,
                accentColor: AppColors.present,
                backgroundTint: AppColors.presentLight,
              ),
              SummaryCard(
                label: l10n.halfDayWorkers,
                value: '$halfCount',
                icon: Icons.timelapse_rounded,
                accentColor: AppColors.halfDay,
                backgroundTint: AppColors.halfDayLight,
              ),
              SummaryCard(
                label: l10n.absentWorkers,
                value: '$absentCount',
                icon: Icons.cancel_rounded,
                accentColor: AppColors.absent,
                backgroundTint: AppColors.absentLight,
              ),
              SummaryCard(
                label: l10n.todaysWages,
                value: MoneyUtils.formatPaise(totalWages),
                icon: Icons.account_balance_wallet_rounded,
              ),
              SummaryCard(
                label: l10n.todaysCommission,
                value: MoneyUtils.formatPaise(totalComm),
                icon: Icons.trending_up_rounded,
                accentColor: AppColors.present,
              ),
              SummaryCard(
                label: l10n.projectLabourCharge,
                value: MoneyUtils.formatPaise(totalCharge),
                icon: Icons.receipt_long_rounded,
                accentColor: AppColors.textPrimary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
