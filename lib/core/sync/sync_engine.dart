import 'sync_models.dart';
import 'sync_policy.dart';

/// Mutex-locked offline-first synchronization engine:
///   Phase A: Push queued local mutations in strict FK order (idempotent upserts).
///   Phase B: Incremental pull per table using a 5-second overlap cursor.
class SyncEngine {
  SyncEngine({
    required LocalSyncStore localStore,
    required RemoteSyncClient remoteClient,
  })  : _local = localStore,
        _remote = remoteClient;

  final LocalSyncStore _local;
  final RemoteSyncClient _remote;
  bool _isRunning = false;

  bool get isRunning => _isRunning;

  Future<SyncRunResult> runOnce({
    required String contractorId,
    DateTime? nowUtc,
  }) async {
    if (_isRunning) {
      return SyncRunResult(
        pushedCount: 0,
        pulledCount: 0,
        failedCount: 0,
        conflictCount: await _local.countConflicts(),
        remainingPendingCount: await _local.countPending(),
        skippedAlreadyRunning: true,
      );
    }

    _isRunning = true;
    final now = (nowUtc ?? DateTime.now()).toUtc();
    var pushed = 0;
    var pulled = 0;
    var failed = 0;
    String? lastError;

    try {
      // Phase A: Outbox push sorted by FK parent-first order
      final ready = await _local.getReadyItems(now);
      ready.sort(
        (a, b) => SyncPolicy.orderIndex(a.tableName)
            .compareTo(SyncPolicy.orderIndex(b.tableName)),
      );

      for (final item in ready) {
        try {
          await _remote.upsertRow(item.tableName, item.payload);
          await _local.markSynced(item, now);
          pushed++;
        } on RemoteSyncException catch (e) {
          lastError = e.message;
          final kind = SyncPolicy.classifyError(
            statusCode: e.statusCode,
            pgCode: e.pgCode,
          );
          if (kind == SyncErrorKind.permanent) {
            await _local.markFailed(item, e.message);
            failed++;
          } else if (kind == SyncErrorKind.authExpired) {
            final retryAt = now.add(SyncPolicy.backoffForAttempt(item.attempts + 1));
            await _local.scheduleRetry(item, item.attempts + 1, retryAt, e.message);
            break; // Stop pushing until token refreshes; never drop pending items!
          } else {
            final nextAttempts = item.attempts + 1;
            final retryAt = now.add(SyncPolicy.backoffForAttempt(nextAttempts));
            await _local.scheduleRetry(item, nextAttempts, retryAt, e.message);
          }
        } catch (e) {
          lastError = e.toString();
          final nextAttempts = item.attempts + 1;
          final retryAt = now.add(SyncPolicy.backoffForAttempt(nextAttempts));
          await _local.scheduleRetry(item, nextAttempts, retryAt, e.toString());
        }
      }

      // Phase B: Incremental pull per table with 5s overlap window
      for (final table in SyncPolicy.tableOrder) {
        final cursor = await _local.getLastPulledAt(table);
        final querySince =
            cursor?.subtract(SyncPolicy.pullOverlap);
        try {
          final rows = await _remote.fetchSince(
            tableName: table,
            contractorId: contractorId,
            sinceUtc: querySince,
          );
          if (rows.isNotEmpty) {
            pulled += await _local.applyRemoteRows(table, rows);
          }
          await _local.setLastPulledAt(table, now);
        } catch (e) {
          lastError ??= e.toString();
        }
      }

      return SyncRunResult(
        pushedCount: pushed,
        pulledCount: pulled,
        failedCount: failed,
        conflictCount: await _local.countConflicts(),
        remainingPendingCount: await _local.countPending(),
        skippedAlreadyRunning: false,
        lastError: lastError,
      );
    } finally {
      _isRunning = false;
    }
  }
}
