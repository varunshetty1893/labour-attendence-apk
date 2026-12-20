import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/summary_card.dart';

/// Screen 19 — Daily Attendance Summary.
class DailySummaryScreen extends StatelessWidget {
  const DailySummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.dailySummary)),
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
                value: '0',
                icon: Icons.check_circle_rounded,
                accentColor: AppColors.present,
                backgroundTint: AppColors.presentLight,
              ),
              SummaryCard(
                label: l10n.halfDayWorkers,
                value: '0',
                icon: Icons.timelapse_rounded,
                accentColor: AppColors.halfDay,
                backgroundTint: AppColors.halfDayLight,
              ),
              SummaryCard(
                label: l10n.absentWorkers,
                value: '0',
                icon: Icons.cancel_rounded,
                accentColor: AppColors.absent,
                backgroundTint: AppColors.absentLight,
              ),
              SummaryCard(
                label: l10n.todaysWages,
                value: MoneyUtils.formatPaise(0),
                icon: Icons.account_balance_wallet_rounded,
              ),
              SummaryCard(
                label: l10n.todaysCommission,
                value: MoneyUtils.formatPaise(0),
                icon: Icons.trending_up_rounded,
                accentColor: AppColors.present,
              ),
              SummaryCard(
                label: l10n.projectLabourCharge,
                value: MoneyUtils.formatPaise(0),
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
