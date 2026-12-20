import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constants/app_enums.dart';

/// Immutable snapshot displayed in the honest SyncStatusBanner and Settings screen.
class SyncStatusInfo {
  const SyncStatusInfo({
    required this.state,
    this.pendingCount = 0,
    this.conflictCount = 0,
    this.failedCount = 0,
    this.lastSyncedAt,
    this.lastError,
  });

  final SyncState state;
  final int pendingCount;
  final int conflictCount;
  final int failedCount;
  final DateTime? lastSyncedAt;
  final String? lastError;

  /// Pure honesty rule: NEVER reports `onlineSynced` if pending, failed, or conflict items exist.
  static SyncState deriveHonestState({
    required bool isOnline,
    required bool isSyncing,
    required int pendingCount,
    required int conflictCount,
    required int failedCount,
  }) {
    if (isSyncing) return SyncState.syncing;
    if (conflictCount > 0) return SyncState.conflictNeedsReview;
    if (failedCount > 0) return SyncState.syncError;
    if (!isOnline) return SyncState.offline;
    if (pendingCount > 0) return SyncState.pendingChanges;
    return SyncState.onlineSynced;
  }

  SyncStatusInfo copyWith({
    SyncState? state,
    int? pendingCount,
    int? conflictCount,
    int? failedCount,
    DateTime? lastSyncedAt,
    String? lastError,
  }) {
    return SyncStatusInfo(
      state: state ?? this.state,
      pendingCount: pendingCount ?? this.pendingCount,
      conflictCount: conflictCount ?? this.conflictCount,
      failedCount: failedCount ?? this.failedCount,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastError: lastError ?? this.lastError,
    );
  }
}

/// Phase 4 connects this notifier to SyncEngine + connectivity monitor.
class SyncStatusNotifier extends Notifier<SyncStatusInfo> {
  @override
  SyncStatusInfo build() => const SyncStatusInfo(state: SyncState.offline);

  void updateFromMetrics({
    required bool isOnline,
    required bool isSyncing,
    required int pendingCount,
    required int conflictCount,
    required int failedCount,
    DateTime? lastSyncedAt,
    String? lastError,
  }) {
    state = SyncStatusInfo(
      state: SyncStatusInfo.deriveHonestState(
        isOnline: isOnline,
        isSyncing: isSyncing,
        pendingCount: pendingCount,
        conflictCount: conflictCount,
        failedCount: failedCount,
      ),
      pendingCount: pendingCount,
      conflictCount: conflictCount,
      failedCount: failedCount,
      lastSyncedAt: lastSyncedAt ?? state.lastSyncedAt,
      lastError: lastError,
    );
  }

  Future<void> triggerManualSync() async {
    state = state.copyWith(
      state: SyncStatusInfo.deriveHonestState(
        isOnline: false,
        isSyncing: false,
        pendingCount: state.pendingCount,
        conflictCount: state.conflictCount,
        failedCount: state.failedCount,
      ),
    );
  }
}

final syncStatusProvider = NotifierProvider<SyncStatusNotifier, SyncStatusInfo>(
  SyncStatusNotifier.new,
);
