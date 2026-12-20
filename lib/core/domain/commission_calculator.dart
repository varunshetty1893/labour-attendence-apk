import '../constants/app_enums.dart';

class CommissionEntry {
  const CommissionEntry({
    required this.workDateIso,
    required this.workSiteId,
    required this.workerId,
    required this.status,
    required this.customerChargePaise,
    required this.workerEarningPaise,
  });

  final String workDateIso;
  final String workSiteId;
  final String workerId;
  final AttendanceStatus status;
  final int customerChargePaise;
  final int workerEarningPaise;
}

class CommissionSummary {
  const CommissionSummary({
    required this.totalProjectLabourChargePaise,
    required this.totalWorkerPaymentsPaise,
    required this.contractorCommissionPaise,
  });

  final int totalProjectLabourChargePaise;
  final int totalWorkerPaymentsPaise;
  final int contractorCommissionPaise;
}

/// Computes contractor commission (calculated margin ONLY — never cash collected).
/// Absent days are strictly excluded.
class CommissionCalculator {
  const CommissionCalculator._();

  static CommissionSummary summarize(Iterable<CommissionEntry> entries) {
    var totalCharge = 0;
    var totalWorker = 0;

    for (final entry in entries) {
      if (entry.status == AttendanceStatus.absent) continue;
      totalCharge += entry.customerChargePaise;
      totalWorker += entry.workerEarningPaise;
    }

    return CommissionSummary(
      totalProjectLabourChargePaise: totalCharge,
      totalWorkerPaymentsPaise: totalWorker,
      contractorCommissionPaise: totalCharge - totalWorker,
    );
  }

  static Map<String, CommissionSummary> groupBySite(
    Iterable<CommissionEntry> entries,
  ) {
    final grouped = <String, List<CommissionEntry>>{};
    for (final entry in entries) {
      grouped.putIfAbsent(entry.workSiteId, () => []).add(entry);
    }
    return grouped.map((siteId, list) => MapEntry(siteId, summarize(list)));
  }

  static Map<String, CommissionSummary> groupByWorker(
    Iterable<CommissionEntry> entries,
  ) {
    final grouped = <String, List<CommissionEntry>>{};
    for (final entry in entries) {
      grouped.putIfAbsent(entry.workerId, () => []).add(entry);
    }
    return grouped.map((workerId, list) => MapEntry(workerId, summarize(list)));
  }
}
