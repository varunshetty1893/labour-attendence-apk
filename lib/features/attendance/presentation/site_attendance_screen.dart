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

/// Screen 17 — Site-Wise Attendance.
/// Shows ALL active workers immediately (no forced pre-assignment step),
/// supports Present / Half Day / 1.5 Day / Absent, and locks any worker
/// already marked Present / Half-Day / 1.5x at another site on the same date.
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
      'present' => AttendanceStatus.present,
      'half_day' => AttendanceStatus.halfDay,
      'one_and_half' => AttendanceStatus.oneAndHalfDay,
      _ => AttendanceStatus.absent,
    };
  }

  ShiftSlot _slotFromDb(String? s) {
    return switch (s) {
      'morning' => ShiftSlot.morning,
      'afternoon' => ShiftSlot.afternoon,
      _ => ShiftSlot.fullDay,
    };
  }

  String? _lockedOtherSiteName(
    String workerId,
    List<AttendanceAllocation> allAllocations,
    List<WorkSite> allSites,
  ) {
    final other = allAllocations
        .where((a) =>
            a.workerId == workerId &&
            a.workSiteId != widget.siteId &&
            a.status != 'absent')
        .firstOrNull;
    if (other == null) return null;
    return allSites
            .where((s) => s.id == other.workSiteId)
            .firstOrNull
            ?.siteName ??
        'Other Site';
  }

  void _markAllPresent(
    List<Worker> activeWorkers,
    List<AttendanceAllocation> allAllocations,
    List<WorkSite> allSites,
  ) {
    setState(() {
      for (final w in activeWorkers) {
        if (_lockedOtherSiteName(w.id, allAllocations, allSites) == null) {
          _draftStatuses[w.id] = AttendanceStatus.present;
        }
      }
    });
  }

  Future<void> _saveAll(
    List<Worker> activeWorkers,
    List<SiteAssignment> siteAssignments,
    List<AttendanceAllocation> allAllocations,
    List<WorkSite> allSites,
  ) async {
    if (_isSaving || activeWorkers.isEmpty) return;
    setState(() => _isSaving = true);

    final l10n = AppLocalizations.of(context);
    final repo = ref.read(paintTrackRepositoryProvider);
    final contractorId = ref.read(activeContractorIdProvider);
    final dateIso =
        AppDateUtils.toIsoDate(ref.read(selectedAttendanceDateProvider));
    const uuid = Uuid();

    try {
      for (final w in activeWorkers) {
        // Never overwrite or double-mark a worker locked at another work site
        if (_lockedOtherSiteName(w.id, allAllocations, allSites) != null) {
          continue;
        }

        final existingAlloc = allAllocations
            .where((a) => a.workSiteId == widget.siteId && a.workerId == w.id)
            .firstOrNull;
        final assignment =
            siteAssignments.where((a) => a.workerId == w.id).firstOrNull;

        final chosen = _draftStatuses[w.id] ??
            (existingAlloc != null
                ? _statusFromDb(existingAlloc.status)
                : (assignment != null
                    ? AttendanceStatus.present
                    : AttendanceStatus.absent));

        // Skip workers who were neither assigned, previously saved, nor tapped
        if (existingAlloc == null &&
            assignment == null &&
            !_draftStatuses.containsKey(w.id)) {
          continue;
        }

        await repo.saveWorkerSiteAttendance(
          contractorId: contractorId,
          workSiteId: widget.siteId,
          workerId: w.id,
          dateIso: dateIso,
          slot: _slotFromDb(assignment?.shiftSlot ?? existingAlloc?.shiftSlot),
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
    final allWorkers = ref.watch(workersStreamProvider).valueOrNull ?? const [];
    final activeWorkers = allWorkers.where((w) => w.isActive).toList();
    final assignments =
        ref.watch(assignmentsForSelectedDateProvider).valueOrNull ?? const [];
    final allAllocations =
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
            onPressed: () =>
                context.push('/work-sites/${widget.siteId}/assign'),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              if (activeWorkers.isNotEmpty) ...[
                BigButton(
                  label: l10n.markAllPresent,
                  icon: Icons.done_all_rounded,
                  backgroundColor: AppColors.present,
                  onPressed: () => _markAllPresent(
                    activeWorkers,
                    allAllocations,
                    sites,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Expanded(
                child: activeWorkers.isEmpty
                    ? EmptyState(
                        icon: Icons.groups_rounded,
                        title: l10n.noDataYet,
                        message: l10n.addWorker,
                        actionLabel: l10n.addWorker,
                        onAction: () => context.push(AppRoutes.addWorker),
                      )
                    : ListView.separated(
                        itemCount: activeWorkers.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (ctx, i) {
                          final w = activeWorkers[i];
                          final lockedSite = _lockedOtherSiteName(
                            w.id,
                            allAllocations,
                            sites,
                          );
                          final existingAlloc = allAllocations
                              .where((al) =>
                                  al.workSiteId == widget.siteId &&
                                  al.workerId == w.id)
                              .firstOrNull;
                          final isAssigned =
                              siteAssignments.any((a) => a.workerId == w.id);

                          final status = _draftStatuses[w.id] ??
                              (existingAlloc != null
                                  ? _statusFromDb(existingAlloc.status)
                                  : (isAssigned
                                      ? AttendanceStatus.present
                                      : AttendanceStatus.absent));

                          return AttendanceToggleRow(
                            workerName: w.fullName,
                            subtitle:
                                '${w.workerCode} · ${MoneyUtils.formatPaise(w.workerRatePaise)}',
                            status: status,
                            lockedAtSiteName: lockedSite,
                            onChanged: (next) =>
                                setState(() => _draftStatuses[w.id] = next),
                          );
                        },
                      ),
              ),
              if (activeWorkers.isNotEmpty) ...[
                const SizedBox(height: 12),
                BigButton(
                  label: l10n.saveAttendance,
                  icon: Icons.save_rounded,
                  isLoading: _isSaving,
                  onPressed: () => _saveAll(
                    activeWorkers,
                    siteAssignments,
                    allAllocations,
                    sites,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
