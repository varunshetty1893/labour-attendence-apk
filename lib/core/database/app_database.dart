import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'paint_track_tables.dart';

part 'app_database.g.dart';

/// PaintTrack local offline-first SQLite database.
/// Run `dart run build_runner build --delete-conflicting-outputs` after installing Flutter SDK
/// to generate `app_database.g.dart`.
@DriftDatabase(
  tables: [
    Profiles,
    Workers,
    WorkerRateHistories,
    Customers,
    WorkSites,
    SiteAssignments,
    AttendanceRecords,
    AttendanceAllocations,
    WorkerAdvances,
    WeeklySettlements,
    WorkerPayments,
    PaymentAllocations,
    AuditLogs,
    SiteOwnerPayments,
    SyncQueueEntries,
    SyncMetadataEntries,
    AppPreferences,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(siteOwnerPayments);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'painttrack.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
