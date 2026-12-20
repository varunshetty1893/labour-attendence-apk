import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/domain/settlement_calculator.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/status_badge.dart';

/// Screen 20 — Weekly Settlement (aggregates attendance across ALL work sites).
class WeeklySettlementScreen extends ConsumerStatefulWidget {
  const WeeklySettlementScreen({super.key});

  @override
  ConsumerState<WeeklySettlementScreen> createState() =>
      _WeeklySettlementScreenState();
}

class _WeeklySettlementScreenState
    extends ConsumerState<WeeklySettlementScreen> {
  late DateTime _anchorDate = DateTime.now();
  DateTimeRange? _customRange;

  Future<void> _pickCustomRange(DateTime currentStart, DateTime currentEnd) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      initialDateRange: _customRange ??
          DateTimeRange(start: currentStart, end: currentEnd),
    );
    if (picked != null) {
      setState(() => _customRange = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (weekStart, weekEnd) = AppDateUtils.weekRangeForDate(_anchorDate);
    final start = _customRange?.start ?? weekStart;
    final end = _customRange?.end ?? weekEnd;
    final startIso = AppDateUtils.toIsoDate(start);
    final endIso = AppDateUtils.toIsoDate(end);

    final workers = (ref.watch(workersStreamProvider).valueOrNull ?? const [])
        .where((w) => w.isActive)
        .toList();
    final repo = ref.watch(paintTrackRepositoryProvider);
    final contractorId = ref.watch(activeContractorIdProvider);

    // Watch advances & payments so screen auto-refreshes after recording either
    ref.watch(advancesStreamProvider);
    ref.watch(paymentsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.weeklySettlement)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left_rounded, size: 30),
                      onPressed: () => setState(() {
                        _customRange = null;
                        _anchorDate =
                            _anchorDate.subtract(const Duration(days: 7));
                      }),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () => _pickCustomRange(start, end),
                        child: Column(
                          children: [
                            Text(
                              '${AppDateUtils.formatDisplay(start)} — ${AppDateUtils.formatDisplay(end)}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              l10n.midWeekRange,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_right_rounded, size: 30),
                      onPressed: () => setState(() {
                        _customRange = null;
                        _anchorDate = _anchorDate.add(const Duration(days: 7));
                      }),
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
                    label: l10n.recordAdvance,
                    icon: Icons.money_off_rounded,
                    isOutlined: true,
                    onPressed: () => context.push(AppRoutes.recordAdvance),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: BigButton(
                    label: l10n.paymentHistory,
                    icon: Icons.receipt_long_rounded,
                    isOutlined: true,
                    onPressed: () => context.push(AppRoutes.paymentHistory),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: workers.isEmpty
                  ? EmptyState(
                      icon: Icons.payments_outlined,
                      title: l10n.noDataYet,
                      message: l10n.addWorker,
                      actionLabel: l10n.addWorker,
                      onAction: () => context.push(AppRoutes.addWorker),
                    )
                  : ListView.separated(
                      itemCount: workers.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (ctx, i) {
                        final w = workers[i];
                        return FutureBuilder<SettlementCalculation>(
                          future: repo.computeWorkerWeeklySettlement(
                            contractorId: contractorId,
                            workerId: w.id,
                            weekStartIso: startIso,
                            weekEndIso: endIso,
                          ),
                          builder: (ctx, snap) {
                            final calc = snap.data;
                            if (calc == null) {
                              return Card(
                                child: ListTile(title: Text(w.fullName)),
                              );
                            }

                            final (Color fg, Color bg, String badge) =
                                switch (calc.status) {
                              PaymentStatus.paid => (
                                  AppColors.present,
                                  AppColors.presentLight,
                                  l10n.statusPaid,
                                ),
                              PaymentStatus.partiallyPaid => (
                                  AppColors.halfDay,
                                  AppColors.halfDayLight,
                                  l10n.statusPartiallyPaid,
                                ),
                              PaymentStatus.pending => (
                                  AppColors.absent,
                                  AppColors.absentLight,
                                  l10n.statusPending,
                                ),
                            };

                            return Card(
                              child: ListTile(
                                minTileHeight: 76,
                                title: Text(
                                  w.fullName,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                subtitle: Text(
                                  '${calc.fullDays}F · ${calc.halfDays}H · ${calc.absentDays}A  |  ${l10n.amountPayable}: ${MoneyUtils.formatPaise(calc.netPayablePaise)}',
                                ),
                                trailing: StatusBadge(
                                  label: badge,
                                  color: fg,
                                  backgroundColor: bg,
                                ),
                                onTap: () => ctx.push(
                                  '/payments/worker/${w.id}?start=$startIso&end=$endIso',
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
