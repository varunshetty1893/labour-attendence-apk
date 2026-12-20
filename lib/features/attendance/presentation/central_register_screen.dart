import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/status_badge.dart';

/// Screen 18 — Central Attendance Register (all workers across all sites).
class CentralRegisterScreen extends ConsumerStatefulWidget {
  const CentralRegisterScreen({super.key});

  @override
  ConsumerState<CentralRegisterScreen> createState() =>
      _CentralRegisterScreenState();
}

class _CentralRegisterScreenState extends ConsumerState<CentralRegisterScreen> {
  String _filter = 'all';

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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selectedDate = ref.watch(selectedAttendanceDateProvider);
    final recordsAsync = ref.watch(attendanceForSelectedDateProvider);
    final workers = ref.watch(workersStreamProvider).valueOrNull ?? const [];
    final allocations =
        ref.watch(allocationsForSelectedDateProvider).valueOrNull ?? const [];
    final sites = ref.watch(workSitesStreamProvider).valueOrNull ?? const [];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.centralRegister),
        actions: [
          TextButton.icon(
            onPressed: () => _pickDate(selectedDate),
            icon: const Icon(Icons.calendar_today_rounded, size: 18),
            label: Text(AppDateUtils.formatDisplay(selectedDate)),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChip(
                    label: Text(l10n.all),
                    selected: _filter == 'all',
                    onSelected: (_) => setState(() => _filter = 'all'),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: Text(l10n.presentWorkers),
                    selected: _filter == 'present',
                    onSelected: (_) => setState(() => _filter = 'present'),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: Text(l10n.halfDayWorkers),
                    selected: _filter == 'half_day',
                    onSelected: (_) => setState(() => _filter = 'half_day'),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: Text(l10n.absentWorkers),
                    selected: _filter == 'absent',
                    onSelected: (_) => setState(() => _filter = 'absent'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: recordsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text(e.toString())),
                data: (records) {
                  final filtered = _filter == 'all'
                      ? records
                      : records.where((r) => r.dayStatus == _filter).toList();
                  if (filtered.isEmpty) {
                    return EmptyState(
                      icon: Icons.table_chart_outlined,
                      title: l10n.noDataYet,
                      message: AppDateUtils.formatDisplay(selectedDate),
                    );
                  }

                  return ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (ctx, i) {
                      final rec = filtered[i];
                      final worker = workers
                          .where((w) => w.id == rec.workerId)
                          .firstOrNull;
                      final workerAllocs = allocations
                          .where((a) => a.attendanceRecordId == rec.id)
                          .toList();
                      final siteNames = workerAllocs
                          .map((a) =>
                              sites
                                  .where((s) => s.id == a.workSiteId)
                                  .firstOrNull
                                  ?.siteName ??
                              '')
                          .where((n) => n.isNotEmpty)
                          .join(' + ');

                      final (Color fg, Color bg, String label) =
                          switch (rec.dayStatus) {
                        'present' => (
                            AppColors.present,
                            AppColors.presentLight,
                            l10n.statusPresent,
                          ),
                        'one_and_half' => (
                            AppColors.primary,
                            AppColors.primaryLight,
                            l10n.statusOneAndHalf,
                          ),
                        'half_day' => (
                            AppColors.halfDay,
                            AppColors.halfDayLight,
                            l10n.statusHalfDay,
                          ),
                        _ => (
                            AppColors.absent,
                            AppColors.absentLight,
                            l10n.statusAbsent,
                          ),
                      };

                      return Card(
                        child: ListTile(
                          minTileHeight: 68,
                          title: Text(
                            worker?.fullName ?? rec.workerId,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          subtitle: Text(
                            '${siteNames.isEmpty ? '-' : siteNames} · ${MoneyUtils.formatPaise(rec.totalWorkerEarningPaise)}',
                          ),
                          trailing: StatusBadge(
                            label: label,
                            color: fg,
                            backgroundColor: bg,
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
