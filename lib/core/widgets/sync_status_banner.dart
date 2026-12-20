import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../constants/app_colors.dart';
import '../constants/app_enums.dart';
import '../sync/sync_status_provider.dart';

/// Displays an honest cloud synchronization state (never fakes "Synced").
class SyncStatusBanner extends StatelessWidget {
  const SyncStatusBanner({
    super.key,
    required this.info,
    this.onTap,
  });

  final SyncStatusInfo info;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (IconData icon, Color fg, Color bg, String text) = switch (info.state) {
      SyncState.onlineSynced => (
          Icons.cloud_done_rounded,
          AppColors.present,
          AppColors.presentLight,
          l10n.syncOnline,
        ),
      SyncState.offline => (
          Icons.cloud_off_rounded,
          AppColors.offline,
          AppColors.offlineLight,
          l10n.syncOffline,
        ),
      SyncState.syncing => (
          Icons.sync_rounded,
          AppColors.primary,
          AppColors.primaryLight,
          l10n.syncSyncing,
        ),
      SyncState.pendingChanges => (
          Icons.cloud_upload_rounded,
          AppColors.halfDay,
          AppColors.halfDayLight,
          l10n.syncPending(info.pendingCount),
        ),
      SyncState.syncError => (
          Icons.error_outline_rounded,
          AppColors.absent,
          AppColors.absentLight,
          l10n.syncError,
        ),
      SyncState.conflictNeedsReview => (
          Icons.warning_amber_rounded,
          AppColors.warning,
          AppColors.warningLight,
          l10n.syncConflict(info.conflictCount),
        ),
    };

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Icon(icon, size: 20, color: fg),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: fg,
                  ),
                ),
              ),
              if (onTap != null)
                Icon(Icons.chevron_right_rounded, size: 20, color: fg),
            ],
          ),
        ),
      ),
    );
  }
}
