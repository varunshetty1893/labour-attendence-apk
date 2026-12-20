import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:workmanager/workmanager.dart';

/// Background sync task identifier shared by Android WorkManager and iOS BGAppRefreshTask.
const String kPaintTrackSyncTask = 'painttrack_background_sync';

/// Registers periodic background sync (15-min Android minimum with network constraint).
/// On iOS, BGAppRefreshTask is best-effort; foreground/resume/connectivity listeners
/// provide the primary sync guarantee.
class BackgroundSyncScheduler {
  const BackgroundSyncScheduler._();

  static Future<void> initializeAndRegister(
    void Function() callbackDispatcher,
  ) async {
    await Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
    await Workmanager().registerPeriodicTask(
      kPaintTrackSyncTask,
      kPaintTrackSyncTask,
      frequency: const Duration(minutes: 15),
      constraints: Constraints(networkType: NetworkType.connected),
      existingWorkPolicy: ExistingWorkPolicy.keep,
    );
  }

  static Future<void> enqueueOneTimeSync() async {
    await Workmanager().registerOneOffTask(
      '${kPaintTrackSyncTask}_once',
      kPaintTrackSyncTask,
      constraints: Constraints(networkType: NetworkType.connected),
    );
  }

  static Stream<bool> onlineChanges() {
    return Connectivity().onConnectivityChanged.map(
          (results) => results.any((r) => r != ConnectivityResult.none),
        );
  }
}
