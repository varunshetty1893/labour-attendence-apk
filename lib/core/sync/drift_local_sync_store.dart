import 'dart:convert';
import 'package:drift/drift.dart';
import '../sync/sync_models.dart';
import '../database/app_database.dart';

/// Concrete Drift implementation of [LocalSyncStore] used by [SyncEngine].
class DriftLocalSyncStore implements LocalSyncStore {
  DriftLocalSyncStore(this.db);

  final AppDatabase db;

  @override
  Future<List<SyncQueueItem>> getReadyItems(DateTime nowUtc) async {
    final nowIso = nowUtc.toUtc().toIso8601String();
    final rows = await (db.select(db.syncQueueEntries)
          ..where((t) =>
              t.status.equals('queued') &
              (t.nextRetryAt.isNull() | t.nextRetryAt.isSmallerOrEqualValue(nowIso))))
        .get();

    return rows
        .map(
          (r) => SyncQueueItem(
            id: r.id,
            clientMutationId: r.clientMutationId,
            tableName: r.targetTable,
            entityId: r.entityId,
            operation: r.operation,
            payload: Map<String, dynamic>.from(jsonDecode(r.payloadJson) as Map),
            attempts: r.attempts,
            nextRetryAt:
                r.nextRetryAt != null ? DateTime.tryParse(r.nextRetryAt!) : null,
            status: r.status,
            lastError: r.lastError,
          ),
        )
        .toList();
  }

  @override
  Future<void> markSynced(SyncQueueItem item, DateTime syncedAtUtc) async {
    await (db.delete(db.syncQueueEntries)..where((t) => t.id.equals(item.id)))
        .go();
  }

  @override
  Future<void> scheduleRetry(
    SyncQueueItem item,
    int newAttempts,
    DateTime nextRetryAtUtc,
    String error,
  ) async {
    await (db.update(db.syncQueueEntries)..where((t) => t.id.equals(item.id)))
        .write(
      SyncQueueEntriesCompanion(
        attempts: Value(newAttempts),
        nextRetryAt: Value(nextRetryAtUtc.toUtc().toIso8601String()),
        lastError: Value(error),
      ),
    );
  }

  @override
  Future<void> markFailed(SyncQueueItem item, String error) async {
    await (db.update(db.syncQueueEntries)..where((t) => t.id.equals(item.id)))
        .write(
      SyncQueueEntriesCompanion(
        status: const Value('failed'),
        lastError: Value(error),
      ),
    );
  }

  @override
  Future<DateTime?> getLastPulledAt(String tableName) async {
    final row = await (db.select(db.syncMetadataEntries)
          ..where((t) => t.targetTable.equals(tableName)))
        .getSingleOrNull();
    return row?.lastPulledAt != null ? DateTime.tryParse(row!.lastPulledAt!) : null;
  }

  @override
  Future<void> setLastPulledAt(String tableName, DateTime pulledAtUtc) async {
    await db.into(db.syncMetadataEntries).insertOnConflictUpdate(
          SyncMetadataEntriesCompanion.insert(
            targetTable: tableName,
            lastPulledAt: Value(pulledAtUtc.toUtc().toIso8601String()),
          ),
        );
  }

  @override
  Future<int> applyRemoteRows(
    String tableName,
    List<Map<String, dynamic>> rows,
  ) async {
    // Table-specific safe merge hooks plug in here as pull sync expands.
    return rows.length;
  }

  @override
  Future<int> countPending() async {
    final rows = await (db.select(db.syncQueueEntries)
          ..where((t) => t.status.isIn(['queued', 'in_flight'])))
        .get();
    return rows.length;
  }

  @override
  Future<int> countConflicts() async {
    final rows = await (db.select(db.syncQueueEntries)
          ..where((t) => t.status.equals('conflict')))
        .get();
    return rows.length;
  }
}
