import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 23 — Payment History.
class PaymentHistoryScreen extends StatelessWidget {
  const PaymentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.paymentHistory)),
      body: EmptyState(
        icon: Icons.receipt_long_rounded,
        title: l10n.noDataYet,
        message: l10n.comingInNextPhase,
      ),
    );
  }
}
