import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 20 — Weekly Settlement.
class WeeklySettlementScreen extends StatefulWidget {
  const WeeklySettlementScreen({super.key});

  @override
  State<WeeklySettlementScreen> createState() => _WeeklySettlementScreenState();
}

class _WeeklySettlementScreenState extends State<WeeklySettlementScreen> {
  late DateTime _anchorDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (start, end) = AppDateUtils.weekRangeForDate(_anchorDate);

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
                      onPressed: () => setState(
                        () => _anchorDate =
                            _anchorDate.subtract(const Duration(days: 7)),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        '${AppDateUtils.formatDisplay(start)} — ${AppDateUtils.formatDisplay(end)}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_right_rounded, size: 30),
                      onPressed: () => setState(
                        () => _anchorDate =
                            _anchorDate.add(const Duration(days: 7)),
                      ),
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
            Expanded(
              child: EmptyState(
                icon: Icons.payments_outlined,
                title: l10n.noDataYet,
                message: l10n.comingInNextPhase,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
