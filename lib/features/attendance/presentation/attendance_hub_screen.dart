import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/status_badge.dart';

/// Screen 16 — Date Selection & Active Work Sites Hub (wired to Drift).
class AttendanceHubScreen extends ConsumerWidget {
  const AttendanceHubScreen({super.key});

  Future<void> _pickDate(
    BuildContext context,
    WidgetRef ref,
    DateTime current,
  ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      ref.read(selectedAttendanceDateProvider.notifier).state = picked;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final localeCode = Localizations.localeOf(context).languageCode;
    final selectedDate = ref.watch(selectedAttendanceDateProvider);
    final sitesAsync = ref.watch(workSitesStreamProvider);
    final assignments =
        ref.watch(assignmentsForSelectedDateProvider).valueOrNull ?? const [];
    final allocations =
        ref.watch(allocationsForSelectedDateProvider).valueOrNull ?? const [];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navAttendance)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left_rounded, size: 30),
                      onPressed: () => ref
                          .read(selectedAttendanceDateProvider.notifier)
                          .state = selectedDate.subtract(const Duration(days: 1)),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () => _pickDate(context, ref, selectedDate),
                        child: Column(
                          children: [
                            Text(
                              AppDateUtils.formatDisplay(selectedDate),
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              AppDateUtils.formatDayName(
                                selectedDate,
                                locale: localeCode,
                              ),
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_right_rounded, size: 30),
                      onPressed: () => ref
                          .read(selectedAttendanceDateProvider.notifier)
                          .state = selectedDate.add(const Duration(days: 1)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: BigButton(
                    label: l10n.centralRegister,
                    isOutlined: true,
                    icon: Icons.table_chart_outlined,
                    onPressed: () => context.push(AppRoutes.centralRegister),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: BigButton(
                    label: l10n.dailySummary,
                    isOutlined: true,
                    icon: Icons.summarize_outlined,
                    onPressed: () => context.push(AppRoutes.dailySummary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Expanded(
              child: sitesAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text(e.toString())),
                data: (sites) {
                  final activeSites =
                      sites.where((s) => s.status == 'active').toList();
                  if (activeSites.isEmpty) {
                    return EmptyState(
                      icon: Icons.home_work_outlined,
                      title: l10n.noDataYet,
                      message: l10n.addNewWorkSite,
                      actionLabel: l10n.addNewWorkSite,
                      onAction: () => context.push(AppRoutes.addWorkSite),
                    );
                  }

                  return ListView.separated(
                    itemCount: activeSites.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (ctx, i) {
                      final site = activeSites[i];
                      final assignedCount = assignments
                          .where((a) => a.workSiteId == site.id)
                          .length;
                      final markedCount = allocations
                          .where((a) => a.workSiteId == site.id)
                          .length;

                      return Card(
                        child: ListTile(
                          minTileHeight: 74,
                          leading: CircleAvatar(
                            backgroundColor: markedCount > 0
                                ? AppColors.presentLight
                                : AppColors.primaryLight,
                            child: Icon(
                              markedCount > 0
                                  ? Icons.check_circle_rounded
                                  : Icons.home_work_rounded,
                              color: markedCount > 0
                                  ? AppColors.present
                                  : AppColors.primary,
                            ),
                          ),
                          title: Text(
                            site.siteName,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          subtitle: Text(
                            l10n.workersAssignedCount(assignedCount),
                            style: const TextStyle(fontSize: 14),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (markedCount > 0)
                                StatusBadge(
                                  label: '$markedCount',
                                  color: AppColors.present,
                                  backgroundColor: AppColors.presentLight,
                                  icon: Icons.done_rounded,
                                ),
                              const SizedBox(width: 6),
                              const Icon(Icons.chevron_right_rounded),
                            ],
                          ),
                          onTap: () => ctx.push('/attendance/site/${site.id}'),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
