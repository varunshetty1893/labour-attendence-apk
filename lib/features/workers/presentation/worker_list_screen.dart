import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/status_badge.dart';

/// Screen 06 — Worker List (wired to Drift workersStreamProvider).
class WorkerListScreen extends ConsumerStatefulWidget {
  const WorkerListScreen({super.key});

  @override
  ConsumerState<WorkerListScreen> createState() => _WorkerListScreenState();
}

class _WorkerListScreenState extends ConsumerState<WorkerListScreen> {
  final _searchController = TextEditingController();
  bool _showInactive = false;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final workersAsync = ref.watch(workersStreamProvider);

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
              onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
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
            const SizedBox(height: 10),
            Expanded(
              child: workersAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text(e.toString())),
                data: (workers) {
                  final filtered = workers.where((w) {
                    if (w.isActive == _showInactive) return false;
                    if (_query.isNotEmpty &&
                        !w.fullName.toLowerCase().contains(_query) &&
                        !w.workerCode.toLowerCase().contains(_query)) {
                      return false;
                    }
                    return true;
                  }).toList();

                  if (filtered.isEmpty) {
                    return EmptyState(
                      icon: Icons.groups_rounded,
                      title: l10n.noDataYet,
                      message: l10n.addWorker,
                      actionLabel: l10n.addWorker,
                      onAction: () => context.push(AppRoutes.addWorker),
                    );
                  }

                  return ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (ctx, i) {
                      final w = filtered[i];
                      final isPainter = w.workerType == 'painter';
                      return Card(
                        child: ListTile(
                          minTileHeight: 68,
                          leading: CircleAvatar(
                            backgroundColor: AppColors.primaryLight,
                            child: Icon(
                              isPainter
                                  ? Icons.format_paint_rounded
                                  : Icons.handyman_rounded,
                              color: AppColors.primary,
                            ),
                          ),
                          title: Text(
                            w.fullName,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          subtitle: Text(
                            '${w.workerCode} · ${isPainter ? l10n.workerTypePainter : l10n.workerTypeHelper} · ${MoneyUtils.formatPaise(w.workerRatePaise)}',
                          ),
                          trailing: StatusBadge(
                            label: MoneyUtils.formatPaise(w.commissionRatePaise),
                            color: AppColors.present,
                            backgroundColor: AppColors.presentLight,
                          ),
                          onTap: () => ctx.push('/workers/${w.id}'),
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
