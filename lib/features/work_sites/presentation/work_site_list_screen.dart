import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/status_badge.dart';

/// Screen 12 — Work-Site List (wired to Drift workSitesStreamProvider).
class WorkSiteListScreen extends ConsumerStatefulWidget {
  const WorkSiteListScreen({super.key});

  @override
  ConsumerState<WorkSiteListScreen> createState() => _WorkSiteListScreenState();
}

class _WorkSiteListScreenState extends ConsumerState<WorkSiteListScreen> {
  bool _showCompleted = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sitesAsync = ref.watch(workSitesStreamProvider);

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
            const SizedBox(height: 10),
            Expanded(
              child: sitesAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text(e.toString())),
                data: (sites) {
                  final targetStatus = _showCompleted ? 'completed' : 'active';
                  final filtered =
                      sites.where((s) => s.status == targetStatus).toList();
                  if (filtered.isEmpty) {
                    return EmptyState(
                      icon: Icons.home_work_outlined,
                      title: l10n.noDataYet,
                      message: l10n.addNewWorkSite,
                      actionLabel: l10n.addNewWorkSite,
                      onAction: () => context.push(AppRoutes.addWorkSite),
                    );
                  }
                  return ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (ctx, i) {
                      final site = filtered[i];
                      return Card(
                        child: ListTile(
                          minTileHeight: 68,
                          leading: const CircleAvatar(
                            backgroundColor: AppColors.primaryLight,
                            child: Icon(
                              Icons.home_work_rounded,
                              color: AppColors.primary,
                            ),
                          ),
                          title: Text(
                            site.siteName,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          subtitle: Text(site.address ?? site.startDate),
                          trailing: StatusBadge(
                            label: site.status == 'active'
                                ? l10n.active
                                : l10n.completed,
                            color: site.status == 'active'
                                ? AppColors.present
                                : AppColors.offline,
                            backgroundColor: site.status == 'active'
                                ? AppColors.presentLight
                                : AppColors.offlineLight,
                          ),
                          onTap: () => ctx.push('/work-sites/${site.id}'),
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
