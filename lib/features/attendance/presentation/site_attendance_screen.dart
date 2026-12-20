import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/attendance_toggle_row.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 17 — Site-Wise Attendance (with MARK ALL PRESENT & 1-tap toggles).
class SiteAttendanceScreen extends ConsumerStatefulWidget {
  const SiteAttendanceScreen({super.key, required this.siteId});

  final String siteId;

  @override
  ConsumerState<SiteAttendanceScreen> createState() =>
      _SiteAttendanceScreenState();
}

class _SiteAttendanceScreenState extends ConsumerState<SiteAttendanceScreen> {
  final Map<String, AttendanceStatus> _draftStatuses = {};
  bool _isSaving = false;

  AttendanceStatus _statusFromDb(String? s) {
    return switch (s) {
      'half_day' => AttendanceStatus.halfDay,
      'absent' => AttendanceStatus.absent,
      _ => AttendanceStatus.present,
    };
  }

  ShiftSlot _slotFromDb(String s) {
    return switch (s) {
      'morning' => ShiftSlot.morning,
      'afternoon' => ShiftSlot.afternoon,
      _ => ShiftSlot.fullDay,
    };
  }

  void _markAllPresent(List<SiteAssignment> siteAssignments) {
    setState(() {
      for (final a in siteAssignments) {
        _draftStatuses[a.workerId] = AttendanceStatus.present;
      }
    });
  }

  Future<void> _saveAll(List<SiteAssignment> siteAssignments) async {
    if (_isSaving || siteAssignments.isEmpty) return;
    setState(() => _isSaving = true);

    final l10n = AppLocalizations.of(context);
    final repo = ref.read(paintTrackRepositoryProvider);
    final contractorId = ref.read(activeContractorIdProvider);
    final dateIso =
        AppDateUtils.toIsoDate(ref.read(selectedAttendanceDateProvider));
    const uuid = Uuid();

    try {
      for (final assignment in siteAssignments) {
        final chosen =
            _draftStatuses[assignment.workerId] ?? AttendanceStatus.present;
        await repo.saveWorkerSiteAttendance(
          contractorId: contractorId,
          workSiteId: widget.siteId,
          workerId: assignment.workerId,
          dateIso: dateIso,
          slot: _slotFromDb(assignment.shiftSlot),
          status: chosen,
          recordId: uuid.v4(),
          allocationId: uuid.v4(),
          mutationId: uuid.v4(),
        );
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.present,
          content: Text(l10n.attendanceSaved),
        ),
      );
      context.push(AppRoutes.dailySummary);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selectedDate = ref.watch(selectedAttendanceDateProvider);
    final sites = ref.watch(workSitesStreamProvider).valueOrNull ?? const [];
    final workers = ref.watch(workersStreamProvider).valueOrNull ?? const [];
    final assignments =
        ref.watch(assignmentsForSelectedDateProvider).valueOrNull ?? const [];
    final allocations =
        ref.watch(allocationsForSelectedDateProvider).valueOrNull ?? const [];

    final site = sites.where((s) => s.id == widget.siteId).firstOrNull;
    final siteAssignments =
        assignments.where((a) => a.workSiteId == widget.siteId).toList();

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(site?.siteName ?? l10n.workSite),
            Text(
              AppDateUtils.formatDisplay(selectedDate),
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: l10n.assignWorkers,
            icon: const Icon(Icons.group_add_rounded),
            onPressed: () => context.push('/work-sites/${widget.siteId}/assign'),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              if (siteAssignments.isNotEmpty) ...[
                BigButton(
                  label: l10n.markAllPresent,
                  icon: Icons.done_all_rounded,
                  backgroundColor: AppColors.present,
                  onPressed: () => _markAllPresent(siteAssignments),
                ),
                const SizedBox(height: 12),
              ],
              Expanded(
                child: siteAssignments.isEmpty
                    ? EmptyState(
                        icon: Icons.group_add_rounded,
                        title: l10n.noDataYet,
                        message: l10n.assignWorkers,
                        actionLabel: l10n.assignWorkers,
                        onAction: () =>
                            context.push('/work-sites/${widget.siteId}/assign'),
                      )
                    : ListView.separated(
                        itemCount: siteAssignments.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (ctx, i) {
                          final assignment = siteAssignments[i];
                          final worker = workers
                              .where((w) => w.id == assignment.workerId)
                              .firstOrNull;
                          final existingAlloc = allocations
                              .where((al) =>
                                  al.workSiteId == widget.siteId &&
                                  al.workerId == assignment.workerId)
                              .firstOrNull;

                          final status = _draftStatuses[assignment.workerId] ??
                              _statusFromDb(existingAlloc?.status);

                          return AttendanceToggleRow(
                            workerName: worker?.fullName ?? assignment.workerId,
                            subtitle:
                                '${worker?.workerCode ?? ''} · ${MoneyUtils.formatPaise(worker?.workerRatePaise ?? 0)}',
                            status: status,
                            onChanged: (next) => setState(
                              () => _draftStatuses[assignment.workerId] = next,
                            ),
                          );
                        },
                      ),
              ),
              if (siteAssignments.isNotEmpty) ...[
                const SizedBox(height: 12),
                BigButton(
                  label: l10n.saveAttendance,
                  icon: Icons.save_rounded,
                  isLoading: _isSaving,
                  onPressed: () => _saveAll(siteAssignments),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
