/// Pure Dart sync ordering, retry backoff, and error classification rules.
enum SyncErrorKind { transient, authExpired, permanent }

class SyncPolicy {
  const SyncPolicy._();

  /// Strict parent-first foreign key push/pull order across all 13 synced tables.
  static const List<String> tableOrder = [
    'profiles',
    'customers',
    'workers',
    'worker_rate_history',
    'work_sites',
    'site_assignments',
    'attendance_records',
    'attendance_allocations',
    'worker_advances',
    'weekly_settlements',
    'worker_payments',
    'payment_allocations',
    'audit_logs',
    'site_owner_payments',
  ];

  /// Append-only tables never overwrite or produce update conflicts.
  static const Set<String> appendOnlyTables = {
    'worker_rate_history',
    'worker_advances',
    'worker_payments',
    'payment_allocations',
    'audit_logs',
    'site_owner_payments',
  };

  /// Small overlap window behind `last_pulled_at` to absorb clock skew safely.
  static const Duration pullOverlap = Duration(seconds: 5);

  /// Exponential backoff schedule: 5s, 15s, 45s, 2m, 5m, 15m cap.
  static Duration backoffForAttempt(int attempt) {
    return switch (attempt) {
      <= 0 => Duration.zero,
      1 => const Duration(seconds: 5),
      2 => const Duration(seconds: 15),
      3 => const Duration(seconds: 45),
      4 => const Duration(minutes: 2),
      5 => const Duration(minutes: 5),
      _ => const Duration(minutes: 15),
    };
  }

  static int orderIndex(String tableName) {
    final idx = tableOrder.indexOf(tableName);
    return idx == -1 ? tableOrder.length : idx;
  }

  static SyncErrorKind classifyError({int? statusCode, String? pgCode}) {
    if (statusCode == 401) return SyncErrorKind.authExpired;
    if (statusCode == 400 || statusCode == 403 || statusCode == 404) {
      return SyncErrorKind.permanent;
    }
    if (pgCode != null && pgCode.startsWith('23')) {
      return SyncErrorKind.permanent;
    }
    return SyncErrorKind.transient;
  }
}
