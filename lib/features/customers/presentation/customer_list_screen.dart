import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 10 — Customer List (wired to Drift customersStreamProvider).
class CustomerListScreen extends ConsumerWidget {
  const CustomerListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final customersAsync = ref.watch(customersStreamProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.customersTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.addCustomer),
        icon: const Icon(Icons.person_add_alt_1_rounded),
        label: Text(l10n.addCustomer),
      ),
      body: customersAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (customers) {
          if (customers.isEmpty) {
            return EmptyState(
              icon: Icons.people_outline_rounded,
              title: l10n.noDataYet,
              message: l10n.addCustomer,
              actionLabel: l10n.addCustomer,
              onAction: () => context.push(AppRoutes.addCustomer),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: customers.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (ctx, i) {
              final c = customers[i];
              return Card(
                child: ListTile(
                  minTileHeight: 62,
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.primaryLight,
                    child: Icon(Icons.person_rounded, color: AppColors.primary),
                  ),
                  title: Text(
                    c.fullName,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(c.phone ?? c.notes ?? ''),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
