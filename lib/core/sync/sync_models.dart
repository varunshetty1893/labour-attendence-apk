class SyncQueueItem {
  const SyncQueueItem({
    required this.id,
    required this.clientMutationId,
    required this.tableName,
    required this.entityId,
    required this.operation,
    required this.payload,
    this.attempts = 0,
    this.nextRetryAt,
    this.status = 'queued',
    this.lastError,
  });

  final String id;
  final String clientMutationId;
  final String tableName;
  final String entityId;
  final String operation; // upsert | insert
  final Map<String, dynamic> payload;
  final int attempts;
  final DateTime? nextRetryAt;
  final String status;
  final String? lastError;

  SyncQueueItem copyWith({
    int? attempts,
    DateTime? nextRetryAt,
    String? status,
    String? lastError,
  }) {
    return SyncQueueItem(
      id: id,
      clientMutationId: clientMutationId,
      tableName: tableName,
      entityId: entityId,
      operation: operation,
      payload: payload,
      attempts: attempts ?? this.attempts,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      status: status ?? this.status,
      lastError: lastError ?? this.lastError,
    );
  }
}

class RemoteSyncException implements Exception {
  const RemoteSyncException(
    this.message, {
    this.statusCode,
    this.pgCode,
  });

  final String message;
  final int? statusCode;
  final String? pgCode;

  @override
  String toString() => 'RemoteSyncException($statusCode/$pgCode): $message';
}

class SyncRunResult {
  const SyncRunResult({
    required this.pushedCount,
    required this.pulledCount,
    required this.failedCount,
    required this.conflictCount,
    required this.remainingPendingCount,
    required this.skippedAlreadyRunning,
    this.lastError,
  });

  final int pushedCount;
  final int pulledCount;
  final int failedCount;
  final int conflictCount;
  final int remainingPendingCount;
  final bool skippedAlreadyRunning;
  final String? lastError;
}

/// Abstract remote transport so [SyncEngine] can be unit-tested with fakes.
abstract class RemoteSyncClient {
  Future<void> upsertRow(String tableName, Map<String, dynamic> payload);

  Future<List<Map<String, dynamic>>> fetchSince({
    required String tableName,
    required String contractorId,
    required DateTime? sinceUtc,
    int limit = 200,
  });
}

/// Abstract local outbox/cursor store backed by Drift in production.
abstract class LocalSyncStore {
  Future<List<SyncQueueItem>> getReadyItems(DateTime nowUtc);
  Future<void> markSynced(SyncQueueItem item, DateTime syncedAtUtc);
  Future<void> scheduleRetry(
    SyncQueueItem item,
    int newAttempts,
    DateTime nextRetryAtUtc,
    String error,
  );
  Future<void> markFailed(SyncQueueItem item, String error);
  Future<DateTime?> getLastPulledAt(String tableName);
  Future<void> setLastPulledAt(String tableName, DateTime pulledAtUtc);
  Future<int> applyRemoteRows(String tableName, List<Map<String, dynamic>> rows);
  Future<int> countPending();
  Future<int> countConflicts();
}
