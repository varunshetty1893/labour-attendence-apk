import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 14 — Work-Site Details.
class WorkSiteDetailsScreen extends StatelessWidget {
  const WorkSiteDetailsScreen({super.key, required this.siteId});

  final String siteId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.workSiteDetails)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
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
          EmptyState(
            icon: Icons.history_edu_rounded,
            title: l10n.noDataYet,
            message: l10n.comingInNextPhase,
          ),
        ],
      ),
    );
  }
}
