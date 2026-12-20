import 'sync_policy.dart';

enum ConflictDecision {
  acceptRemote,
  keepLocalPending,
  flagConflictForReview,
}

/// Deterministic conflict detection rule: never silently overwrite newer data.
class ConflictResolver {
  const ConflictResolver._();

  static ConflictDecision evaluate({
    required String tableName,
    required bool localIsPending,
    required int? localBaseServerVersion,
    required int remoteVersion,
  }) {
    // Append-only ledgers never conflict on update (deduped by id / client_request_id).
    if (SyncPolicy.appendOnlyTables.contains(tableName)) {
      return ConflictDecision.acceptRemote;
    }

    if (!localIsPending) {
      return ConflictDecision.acceptRemote;
    }

    final base = localBaseServerVersion ?? 0;
    if (remoteVersion > base) {
      return ConflictDecision.flagConflictForReview;
    }

    return ConflictDecision.keepLocalPending;
  }
}
