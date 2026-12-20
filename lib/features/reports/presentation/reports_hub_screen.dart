import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_routes.dart';

/// Screen 25 — General Reports Hub (all 10 required reports).
class ReportsHubScreen extends StatelessWidget {
  const ReportsHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = <(IconData, String, String)>[
      (Icons.today_rounded, l10n.reportDailyAttendance, AppRoutes.exportReport),
      (Icons.date_range_rounded, l10n.reportWeeklyAttendance, AppRoutes.exportReport),
      (Icons.calendar_month_rounded, l10n.reportMonthlyAttendance, AppRoutes.exportReport),
      (Icons.person_search_rounded, l10n.reportWorkerAttendance, AppRoutes.exportReport),
      (Icons.home_work_rounded, l10n.reportSiteAttendance, AppRoutes.exportReport),
      (Icons.payments_rounded, l10n.reportWeeklySalary, AppRoutes.exportReport),
      (Icons.account_balance_wallet_rounded, l10n.reportMonthlyWage, AppRoutes.exportReport),
      (Icons.trending_up_rounded, l10n.reportCommission, AppRoutes.commissionReport),
      (Icons.money_off_rounded, l10n.reportAdvanceHistory, AppRoutes.exportReport),
      (Icons.receipt_long_rounded, l10n.reportPaymentHistory, AppRoutes.exportReport),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navReports)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (ctx, i) {
          final (icon, title, route) = items[i];
          return Card(
            child: ListTile(
              minTileHeight: 60,
              leading: Icon(icon, color: AppColors.primary, size: 26),
              title: Text(
                title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => ctx.push(route),
            ),
          );
        },
      ),
    );
  }
}
