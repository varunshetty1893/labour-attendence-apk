import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 15 — Assign Workers (supports Full Day and Split Shift Morning / Afternoon).
class AssignWorkersScreen extends ConsumerStatefulWidget {
  const AssignWorkersScreen({super.key, required this.siteId});

  final String siteId;

  @override
  ConsumerState<AssignWorkersScreen> createState() =>
      _AssignWorkersScreenState();
}

class _AssignWorkersScreenState extends ConsumerState<AssignWorkersScreen> {
  ShiftSlot _selectedSlot = ShiftSlot.fullDay;
  bool _isSaving = false;

  Future<void> _pickDate(DateTime current) async {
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

  Future<void> _assignWorker(String workerId) async {
    if (_isSaving) return;
    final l10n = AppLocalizations.of(context);
    final selectedDate = ref.read(selectedAttendanceDateProvider);
    final contractorId = ref.read(activeContractorIdProvider);
    final repo = ref.read(paintTrackRepositoryProvider);
    const uuid = Uuid();

    setState(() => _isSaving = true);
    try {
      await repo.assignWorkerToSite(
        id: uuid.v4(),
        contractorId: contractorId,
        workSiteId: widget.siteId,
        workerId: workerId,
        dateIso: AppDateUtils.toIsoDate(selectedDate),
        slot: _selectedSlot,
        mutationId: uuid.v4(),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.savedLocally)),
      );
    } on ArgumentError catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.absent,
          content: Text(e.message?.toString() ?? l10n.errOverlapAssign),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _removeAssignment(String assignmentId) async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    const uuid = Uuid();
    try {
      await ref.read(paintTrackRepositoryProvider).removeSiteAssignment(
            assignmentId: assignmentId,
            contractorId: ref.read(activeContractorIdProvider),
            mutationId: uuid.v4(),
          );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selectedDate = ref.watch(selectedAttendanceDateProvider);
    final workersAsync = ref.watch(workersStreamProvider);
    final allAssignments =
        ref.watch(assignmentsForSelectedDateProvider).valueOrNull ?? const [];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.assignWorkers)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_today_rounded),
                title: Text(l10n.selectDate),
                subtitle: Text(AppDateUtils.formatDisplay(selectedDate)),
                onTap: () => _pickDate(selectedDate),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.splitShift,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            SegmentedButton<ShiftSlot>(
              segments: [
                ButtonSegment(
                  value: ShiftSlot.fullDay,
                  label: Text(l10n.shiftFullDay),
                ),
                ButtonSegment(
                  value: ShiftSlot.morning,
                  label: Text(l10n.shiftMorning),
                ),
                ButtonSegment(
                  value: ShiftSlot.afternoon,
                  label: Text(l10n.shiftAfternoon),
                ),
              ],
              selected: {_selectedSlot},
              onSelectionChanged: (set) =>
                  setState(() => _selectedSlot = set.first),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: workersAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text(e.toString())),
                data: (workers) {
                  final activeWorkers =
                      workers.where((w) => w.isActive).toList();
                  if (activeWorkers.isEmpty) {
                    return EmptyState(
                      icon: Icons.groups_rounded,
                      title: l10n.noDataYet,
                      message: l10n.addWorker,
                      actionLabel: l10n.addWorker,
                      onAction: () => context.push(AppRoutes.addWorker),
                    );
                  }

                  return ListView.separated(
                    itemCount: activeWorkers.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (ctx, i) {
                      final w = activeWorkers[i];
                      final assignedHere = allAssignments
                          .where((a) =>
                              a.workerId == w.id && a.workSiteId == widget.siteId)
                          .firstOrNull;
                      final assignedElsewhere = allAssignments.any(
                        (a) => a.workerId == w.id && a.workSiteId != widget.siteId,
                      );

                      return Card(
                        child: ListTile(
                          minTileHeight: 64,
                          title: Text(
                            w.fullName,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          subtitle: Text(
                            '${w.workerCode} · ${MoneyUtils.formatPaise(w.workerRatePaise)}',
                          ),
                          trailing: assignedHere != null
                              ? OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: const Size(100, 42),
                                    foregroundColor: AppColors.absent,
                                    side: const BorderSide(color: AppColors.absent),
                                  ),
                                  onPressed: _isSaving
                                      ? null
                                      : () => _removeAssignment(assignedHere.id),
                                  icon: const Icon(Icons.close_rounded, size: 18),
                                  label: Text(l10n.removeAssignment),
                                )
                              : ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(100, 44),
                                    backgroundColor: assignedElsewhere
                                        ? AppColors.halfDay
                                        : AppColors.primary,
                                  ),
                                  onPressed: _isSaving
                                      ? null
                                      : () => _assignWorker(w.id),
                                  child: Text(l10n.assignWorkers),
                                ),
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
