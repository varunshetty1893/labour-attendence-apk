import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 17 — Site-Wise Attendance (with MARK ALL PRESENT & 1-tap toggles).
class SiteAttendanceScreen extends StatelessWidget {
  const SiteAttendanceScreen({super.key, required this.siteId});

  final String siteId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.workSite),
        actions: [
          IconButton(
            tooltip: l10n.assignWorkers,
            icon: const Icon(Icons.group_add_rounded),
            onPressed: () => context.push('/work-sites/$siteId/assign'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            BigButton(
              label: l10n.markAllPresent,
              icon: Icons.done_all_rounded,
              backgroundColor: AppColors.present,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.comingInNextPhase)),
                );
              },
            ),
            Expanded(
              child: EmptyState(
                icon: Icons.fact_check_outlined,
                title: l10n.noDataYet,
                message: l10n.comingInNextPhase,
                actionLabel: l10n.assignWorkers,
                onAction: () => context.push('/work-sites/$siteId/assign'),
              ),
            ),
            BigButton(
              label: l10n.saveAttendance,
              icon: Icons.save_rounded,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.comingInNextPhase)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
