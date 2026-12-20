import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 10 — Customer List.
class CustomerListScreen extends StatelessWidget {
  const CustomerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.customersTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.addCustomer),
        icon: const Icon(Icons.person_add_alt_1_rounded),
        label: Text(l10n.addCustomer),
      ),
      body: EmptyState(
        icon: Icons.people_outline_rounded,
        title: l10n.noDataYet,
        message: l10n.comingInNextPhase,
        actionLabel: l10n.addCustomer,
        onAction: () => context.push(AppRoutes.addCustomer),
      ),
    );
  }
}
