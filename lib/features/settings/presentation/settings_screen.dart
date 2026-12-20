import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/sync/sync_status_provider.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/sync_status_banner.dart';
import '../../auth/presentation/auth_state_provider.dart';

/// Screen 27 — Settings.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final syncInfo = ref.watch(syncStatusProvider);
    final locale = Localizations.localeOf(context).languageCode;

    Future<void> handleLogout() async {
      final message = syncInfo.pendingCount > 0
          ? l10n.warnPendingLogout
          : l10n.logoutConfirm;
      final ok = await showConfirmDialog(
        context,
        title: l10n.logoutConfirmTitle,
        message: message,
        confirmLabel: l10n.logout,
        isDestructive: true,
      );
      if (!ok || !context.mounted) return;
      await ref.read(authStateProvider.notifier).signOut();
      if (!context.mounted) return;
      context.go(AppRoutes.login);
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SyncStatusBanner(info: syncInfo),
          const SizedBox(height: 10),
          BigButton(
            label: l10n.syncNow,
            icon: Icons.sync_rounded,
            isOutlined: true,
            onPressed: () =>
                ref.read(syncStatusProvider.notifier).triggerManualSync(),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.translate_rounded),
                  title: Text(l10n.languageTitle),
                  subtitle: Text(
                    locale == 'kn' ? l10n.languageKannada : l10n.languageEnglish,
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(AppRoutes.language),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.currency_rupee_rounded),
                  title: Text(l10n.currencyLabel),
                  subtitle: const Text('INR (₹)'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.timelapse_rounded),
                  title: Text(l10n.halfDayMethod),
                  subtitle: Text(l10n.halfDayPercentOption),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.event_repeat_rounded),
                  title: Text(l10n.settlementDay),
                  subtitle: Text(l10n.daySun),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: Text(l10n.appInfo),
                  subtitle: Text(l10n.appVersion),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          BigButton(
            label: l10n.logout,
            icon: Icons.logout_rounded,
            backgroundColor: AppColors.absent,
            onPressed: handleLogout,
          ),
        ],
      ),
    );
  }
}
