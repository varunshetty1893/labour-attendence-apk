import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 12 — Work-Site List.
class WorkSiteListScreen extends StatefulWidget {
  const WorkSiteListScreen({super.key});

  @override
  State<WorkSiteListScreen> createState() => _WorkSiteListScreenState();
}

class _WorkSiteListScreenState extends State<WorkSiteListScreen> {
  bool _showCompleted = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.workSitesTitle),
        actions: [
          TextButton.icon(
            onPressed: () => context.push(AppRoutes.customers),
            icon: const Icon(Icons.people_outline_rounded),
            label: Text(l10n.customersTitle),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.addWorkSite),
        icon: const Icon(Icons.add_home_work_rounded),
        label: Text(l10n.addNewWorkSite),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                FilterChip(
                  label: Text(l10n.active),
                  selected: !_showCompleted,
                  onSelected: (_) => setState(() => _showCompleted = false),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: Text(l10n.completed),
                  selected: _showCompleted,
                  onSelected: (_) => setState(() => _showCompleted = true),
                ),
              ],
            ),
            Expanded(
              child: EmptyState(
                icon: Icons.home_work_outlined,
                title: l10n.noDataYet,
                message: l10n.comingInNextPhase,
                actionLabel: l10n.addNewWorkSite,
                onAction: () => context.push(AppRoutes.addWorkSite),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
