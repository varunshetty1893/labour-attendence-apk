import 'package:flutter_test/flutter_test.dart';
import 'package:paint_track/core/constants/app_enums.dart';
import 'package:paint_track/core/sync/conflict_resolver.dart';
import 'package:paint_track/core/sync/sync_engine.dart';
import 'package:paint_track/core/sync/sync_models.dart';
import 'package:paint_track/core/sync/sync_policy.dart';
import 'package:paint_track/core/sync/sync_status_provider.dart';

class _FakeLocalStore implements LocalSyncStore {
  _FakeLocalStore(this.items);

  final List<SyncQueueItem> items;
  final Map<String, DateTime> cursors = {};
  final List<String> syncedIds = [];
  final List<String> failedIds = [];
  final Map<String, int> retriedAttempts = {};

  @override
  Future<List<SyncQueueItem>> getReadyItems(DateTime nowUtc) async =>
      List.of(items.where((i) => i.status == 'queued'));

  @override
  Future<void> markSynced(SyncQueueItem item, DateTime syncedAtUtc) async {
    syncedIds.add(item.id);
    items.removeWhere((i) => i.id == item.id);
  }

  @override
  Future<void> scheduleRetry(
    SyncQueueItem item,
    int newAttempts,
    DateTime nextRetryAtUtc,
    String error,
  ) async {
    retriedAttempts[item.id] = newAttempts;
  }

  @override
  Future<void> markFailed(SyncQueueItem item, String error) async {
    failedIds.add(item.id);
    items.removeWhere((i) => i.id == item.id);
  }

  @override
  Future<DateTime?> getLastPulledAt(String tableName) async => cursors[tableName];

  @override
  Future<void> setLastPulledAt(String tableName, DateTime pulledAtUtc) async {
    cursors[tableName] = pulledAtUtc;
  }

  @override
  Future<int> applyRemoteRows(
    String tableName,
    List<Map<String, dynamic>> rows,
  ) async =>
      rows.length;

  @override
  Future<int> countPending() async => items.length;

  @override
  Future<int> countConflicts() async => 0;
}

class _FakeRemoteClient implements RemoteSyncClient {
  final List<String> pushedOrder = [];
  final Map<String, RemoteSyncException> errorsByTable = {};
  DateTime? lastSeenSince;

  @override
  Future<void> upsertRow(String tableName, Map<String, dynamic> payload) async {
    final err = errorsByTable[tableName];
    if (err != null) throw err;
    pushedOrder.add(tableName);
  }

  @override
  Future<List<Map<String, dynamic>>> fetchSince({
    required String tableName,
    required String contractorId,
    required DateTime? sinceUtc,
    int limit = 200,
  }) async {
    if (tableName == 'workers') {
      lastSeenSince = sinceUtc;
    }
    return const [];
  }
}

void main() {
  test('SyncPolicy backoff escalates and caps at 15 minutes', () {
    expect(SyncPolicy.backoffForAttempt(1), const Duration(seconds: 5));
    expect(SyncPolicy.backoffForAttempt(2), const Duration(seconds: 15));
    expect(SyncPolicy.backoffForAttempt(3), const Duration(seconds: 45));
    expect(SyncPolicy.backoffForAttempt(4), const Duration(minutes: 2));
    expect(SyncPolicy.backoffForAttempt(5), const Duration(minutes: 5));
    expect(SyncPolicy.backoffForAttempt(9), const Duration(minutes: 15));
  });

  test('ConflictResolver never silently overwrites pending attendance conflicts', () {
    expect(
      ConflictResolver.evaluate(
        tableName: 'attendance_records',
        localIsPending: true,
        localBaseServerVersion: 1,
        remoteVersion: 2,
      ),
      ConflictDecision.flagConflictForReview,
    );

    expect(
      ConflictResolver.evaluate(
        tableName: 'worker_payments',
        localIsPending: true,
        localBaseServerVersion: 1,
        remoteVersion: 9,
      ),
      ConflictDecision.acceptRemote,
    );
  });

  test('SyncEngine pushes in strict FK parent-first order and uses 5s pull overlap', () async {
    final baseCursor = DateTime.utc(2026, 12, 20, 10, 0, 10);
    final local = _FakeLocalStore([
      const SyncQueueItem(
        id: '3',
        clientMutationId: 'm3',
        tableName: 'attendance_allocations',
        entityId: 'a1',
        operation: 'upsert',
        payload: {'id': 'a1'},
      ),
      const SyncQueueItem(
        id: '1',
        clientMutationId: 'm1',
        tableName: 'customers',
        entityId: 'c1',
        operation: 'upsert',
        payload: {'id': 'c1'},
      ),
      const SyncQueueItem(
        id: '2',
        clientMutationId: 'm2',
        tableName: 'workers',
        entityId: 'w1',
        operation: 'upsert',
        payload: {'id': 'w1'},
      ),
    ]);
    local.cursors['workers'] = baseCursor;

    final remote = _FakeRemoteClient();
    final engine = SyncEngine(localStore: local, remoteClient: remote);

    final result = await engine.runOnce(
      contractorId: 'u1',
      nowUtc: DateTime.utc(2026, 12, 20, 10, 5, 0),
    );

    expect(remote.pushedOrder, ['customers', 'workers', 'attendance_allocations']);
    expect(result.pushedCount, 3);
    expect(result.remainingPendingCount, 0);
    expect(remote.lastSeenSince, DateTime.utc(2026, 12, 20, 10, 0, 5));
  });

  test('SyncEngine schedules retry on transient error and marks failed on 4xx', () async {
    final local = _FakeLocalStore([
      const SyncQueueItem(
        id: 't1',
        clientMutationId: 'mt1',
        tableName: 'workers',
        entityId: 'w1',
        operation: 'upsert',
        payload: {'id': 'w1'},
      ),
      const SyncQueueItem(
        id: 'p1',
        clientMutationId: 'mp1',
        tableName: 'customers',
        entityId: 'c1',
        operation: 'upsert',
        payload: {'id': 'c1'},
      ),
    ]);
    final remote = _FakeRemoteClient()
      ..errorsByTable['workers'] = const RemoteSyncException('timeout', statusCode: 503)
      ..errorsByTable['customers'] = const RemoteSyncException('RLS denied', statusCode: 403);

    final engine = SyncEngine(localStore: local, remoteClient: remote);
    final result = await engine.runOnce(contractorId: 'u1');

    expect(local.retriedAttempts['t1'], 1);
    expect(local.failedIds, ['p1']);
    expect(result.failedCount, 1);
    expect(result.remainingPendingCount, 1);
  });

  test('deriveHonestState never reports synced when pending, failed, or conflict > 0', () {
    expect(
      SyncStatusInfo.deriveHonestState(
        isOnline: true,
        isSyncing: false,
        pendingCount: 2,
        conflictCount: 0,
        failedCount: 0,
      ),
      SyncState.pendingChanges,
    );
    expect(
      SyncStatusInfo.deriveHonestState(
        isOnline: true,
        isSyncing: false,
        pendingCount: 0,
        conflictCount: 0,
        failedCount: 1,
      ),
      SyncState.syncError,
    );
    expect(
      SyncStatusInfo.deriveHonestState(
        isOnline: true,
        isSyncing: false,
        pendingCount: 0,
        conflictCount: 1,
        failedCount: 0,
      ),
      SyncState.conflictNeedsReview,
    );
    expect(
      SyncStatusInfo.deriveHonestState(
        isOnline: true,
        isSyncing: false,
        pendingCount: 0,
        conflictCount: 0,
        failedCount: 0,
      ),
      SyncState.onlineSynced,
    );
  });
}
