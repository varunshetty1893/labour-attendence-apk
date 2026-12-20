import 'package:drift/drift.dart';

/// Local-only synchronization metadata columns added to every mirrored Supabase table.
mixin SyncColumns on Table {
  TextColumn get syncStatus =>
      text().withDefault(const Constant('pending'))(); // synced | pending | conflict | failed
  IntColumn get serverVersion => integer().nullable()();
  TextColumn get lastSyncedAt => text().nullable()(); // ISO-8601 UTC
  TextColumn get lastSyncError => text().nullable()();
}
