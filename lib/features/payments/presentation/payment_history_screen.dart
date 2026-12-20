import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/status_badge.dart';

/// Screen 23 — Payment History (wired to Drift paymentsStreamProvider).
class PaymentHistoryScreen extends ConsumerWidget {
  const PaymentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final paymentsAsync = ref.watch(paymentsStreamProvider);
    final workers = ref.watch(workersStreamProvider).valueOrNull ?? const [];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.paymentHistory)),
      body: paymentsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (payments) {
          if (payments.isEmpty) {
            return EmptyState(
              icon: Icons.receipt_long_rounded,
              title: l10n.noDataYet,
              message: l10n.weeklySettlement,
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: payments.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (ctx, i) {
              final p = payments[i];
              final worker =
                  workers.where((w) => w.id == p.workerId).firstOrNull;
              return Card(
                child: ListTile(
                  minTileHeight: 68,
                  title: Text(
                    worker?.fullName ?? p.workerId,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    '${p.paymentDate} · ${p.paymentMethod.toUpperCase()} · ${p.receiptNumber}',
                  ),
                  trailing: StatusBadge(
                    label: MoneyUtils.formatPaise(p.amountPaise),
                    color: AppColors.present,
                    backgroundColor: AppColors.presentLight,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
