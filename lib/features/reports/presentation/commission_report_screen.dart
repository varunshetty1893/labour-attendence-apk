import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/summary_card.dart';

/// Screen 24 — Commission Report (separate from worker salary).
class CommissionReportScreen extends StatefulWidget {
  const CommissionReportScreen({super.key});

  @override
  State<CommissionReportScreen> createState() => _CommissionReportScreenState();
}

class _CommissionReportScreenState extends State<CommissionReportScreen> {
  String _period = 'weekly';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.commissionReport)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<String>(
            segments: [
              ButtonSegment(value: 'daily', label: Text(l10n.periodDaily)),
              ButtonSegment(value: 'weekly', label: Text(l10n.periodWeekly)),
              ButtonSegment(value: 'monthly', label: Text(l10n.periodMonthly)),
            ],
            selected: {_period},
            onSelectionChanged: (s) => setState(() => _period = s.first),
          ),
          const SizedBox(height: 16),
          SummaryCard(
            label: l10n.projectLabourCharge,
            value: MoneyUtils.formatPaise(0),
            icon: Icons.receipt_long_rounded,
            accentColor: AppColors.textPrimary,
          ),
          const SizedBox(height: 10),
          SummaryCard(
            label: l10n.totalWorkerPayments,
            value: MoneyUtils.formatPaise(0),
            icon: Icons.groups_rounded,
            accentColor: AppColors.primary,
          ),
          const SizedBox(height: 10),
          SummaryCard(
            label: l10n.commission,
            value: MoneyUtils.formatPaise(0),
            icon: Icons.trending_up_rounded,
            accentColor: AppColors.present,
            backgroundTint: AppColors.presentLight,
          ),
          const SizedBox(height: 14),
          Card(
            color: AppColors.warningLight,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const Icon(Icons.info_outline_rounded, color: AppColors.warning),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.commissionDisclaimer,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          BigButton(
            label: l10n.exportTitle,
            icon: Icons.download_rounded,
            onPressed: () => context.push(AppRoutes.exportReport),
          ),
        ],
      ),
    );
  }
}
