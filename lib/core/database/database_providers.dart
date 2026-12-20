import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/auth/presentation/auth_state_provider.dart';
import '../config/env_config.dart';
import '../sync/drift_local_sync_store.dart';
import '../sync/supabase_sync_client.dart';
import '../sync/sync_engine.dart';
import 'app_database.dart';
import 'paint_track_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final paintTrackRepositoryProvider = Provider<PaintTrackRepository>((ref) {
  return PaintTrackRepository(ref.watch(appDatabaseProvider));
});

final syncEngineProvider = Provider<SyncEngine?>((ref) {
  if (!EnvConfig.isSupabaseConfigured) return null;
  final db = ref.watch(appDatabaseProvider);
  return SyncEngine(
    localStore: DriftLocalSyncStore(db),
    remoteClient: SupabaseSyncClient(Supabase.instance.client),
  );
});

/// Active contractor tenant ID (defaults to 'local_owner' when offline/unconfigured in dev).
final activeContractorIdProvider = Provider<String>((ref) {
  return ref.watch(currentContractorProvider)?.id ?? 'local_owner';
});

final workersStreamProvider = StreamProvider<List<Worker>>((ref) {
  final repo = ref.watch(paintTrackRepositoryProvider);
  final contractorId = ref.watch(activeContractorIdProvider);
  return repo.watchWorkers(contractorId);
});

final customersStreamProvider = StreamProvider<List<Customer>>((ref) {
  final repo = ref.watch(paintTrackRepositoryProvider);
  final contractorId = ref.watch(activeContractorIdProvider);
  return repo.watchCustomers(contractorId);
});

final workSitesStreamProvider = StreamProvider<List<WorkSite>>((ref) {
  final repo = ref.watch(paintTrackRepositoryProvider);
  final contractorId = ref.watch(activeContractorIdProvider);
  return repo.watchWorkSites(contractorId);
});

final advancesStreamProvider = StreamProvider<List<WorkerAdvance>>((ref) {
  final repo = ref.watch(paintTrackRepositoryProvider);
  final contractorId = ref.watch(activeContractorIdProvider);
  return repo.watchAdvances(contractorId);
});

final paymentsStreamProvider = StreamProvider<List<WorkerPayment>>((ref) {
  final repo = ref.watch(paintTrackRepositoryProvider);
  final contractorId = ref.watch(activeContractorIdProvider);
  return repo.watchPayments(contractorId);
});
