import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 06 — Worker List.
class WorkerListScreen extends StatefulWidget {
  const WorkerListScreen({super.key});

  @override
  State<WorkerListScreen> createState() => _WorkerListScreenState();
}

class _WorkerListScreenState extends State<WorkerListScreen> {
  final _searchController = TextEditingController();
  bool _showInactive = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navWorkers)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.addWorker),
        icon: const Icon(Icons.person_add_rounded),
        label: Text(l10n.addWorker),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: l10n.actionSearch,
                prefixIcon: const Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                FilterChip(
                  label: Text(l10n.active),
                  selected: !_showInactive,
                  onSelected: (_) => setState(() => _showInactive = false),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: Text(l10n.inactive),
                  selected: _showInactive,
                  onSelected: (_) => setState(() => _showInactive = true),
                ),
              ],
            ),
            Expanded(
              child: EmptyState(
                icon: Icons.groups_rounded,
                title: l10n.noDataYet,
                message: l10n.comingInNextPhase,
                actionLabel: l10n.addWorker,
                onAction: () => context.push(AppRoutes.addWorker),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
