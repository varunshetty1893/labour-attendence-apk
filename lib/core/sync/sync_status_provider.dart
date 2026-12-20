import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/presentation/auth_state_provider.dart';
import '../constants/app_enums.dart';
import '../database/database_providers.dart';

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

/// Live connectivity + Drift outbox + Supabase SyncEngine coordinator.
/// Never deletes local data on logout or offline transitions.
class SyncStatusNotifier extends Notifier<SyncStatusInfo> {
  bool _isOnline = false;
  bool _isSyncing = false;
  int _pendingCount = 0;
  int _failedCount = 0;
  DateTime? _lastSyncedAt;
  String? _lastError;

  @override
  SyncStatusInfo build() {
    final repo = ref.watch(paintTrackRepositoryProvider);

    final pendingSub = repo.watchPendingSyncCount().listen((count) {
      final increased = count > _pendingCount;
      _pendingCount = count;
      _emit();
      if (increased && _isOnline) {
        unawaited(triggerManualSync());
      }
    });

    final failedSub = repo.watchFailedSyncCount().listen((count) {
      _failedCount = count;
      _emit();
    });

    final connSub = Connectivity().onConnectivityChanged.listen((results) {
      final nowOnline = results.any((r) => r != ConnectivityResult.none);
      final cameOnline = !_isOnline && nowOnline;
      _isOnline = nowOnline;
      _emit();
      if (cameOnline) {
        unawaited(triggerManualSync());
      }
    });

    ref.onDispose(() {
      pendingSub.cancel();
      failedSub.cancel();
      connSub.cancel();
    });

    unawaited(_initConnectivityAndSync());

    return const SyncStatusInfo(state: SyncState.offline);
  }

  Future<void> _initConnectivityAndSync() async {
    final results = await Connectivity().checkConnectivity();
    _isOnline = results.any((r) => r != ConnectivityResult.none);
    _emit();
    if (_isOnline) {
      await triggerManualSync();
    }
  }

  void _emit() {
    state = SyncStatusInfo(
      state: SyncStatusInfo.deriveHonestState(
        isOnline: _isOnline,
        isSyncing: _isSyncing,
        pendingCount: _pendingCount,
        conflictCount: 0,
        failedCount: _failedCount,
      ),
      pendingCount: _pendingCount,
      conflictCount: 0,
      failedCount: _failedCount,
      lastSyncedAt: _lastSyncedAt,
      lastError: _lastError,
    );
  }

  void updateFromMetrics({
    required bool isOnline,
    required bool isSyncing,
    required int pendingCount,
    required int conflictCount,
    required int failedCount,
    DateTime? lastSyncedAt,
    String? lastError,
  }) {
    _isOnline = isOnline;
    _isSyncing = isSyncing;
    _pendingCount = pendingCount;
    _failedCount = failedCount;
    if (lastSyncedAt != null) _lastSyncedAt = lastSyncedAt;
    _lastError = lastError;
    _emit();
  }

  Future<void> triggerManualSync() async {
    if (_isSyncing) return;

    final results = await Connectivity().checkConnectivity();
    _isOnline = results.any((r) => r != ConnectivityResult.none);
    if (!_isOnline) {
      _emit();
      return;
    }

    final engine = ref.read(syncEngineProvider);
    final authUser = ref.read(currentContractorProvider);
    if (engine == null || authUser == null) {
      _emit();
      return;
    }

    _isSyncing = true;
    _lastError = null;
    _emit();

    try {
      final result = await engine.runOnce(contractorId: authUser.id);
      _pendingCount = result.remainingPendingCount;
      _failedCount = result.failedCount;
      _lastError = result.lastError;
      if (result.failedCount == 0 && result.lastError == null) {
        _lastSyncedAt = DateTime.now().toUtc();
      }
    } catch (e) {
      _lastError = e.toString();
    } finally {
      _isSyncing = false;
      _emit();
    }
  }
}

final syncStatusProvider = NotifierProvider<SyncStatusNotifier, SyncStatusInfo>(
  SyncStatusNotifier.new,
);
