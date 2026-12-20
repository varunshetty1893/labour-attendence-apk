import '../constants/app_enums.dart';
import 'wage_calculator.dart';

class SiteAllocationInput {
  const SiteAllocationInput({
    required this.workSiteId,
    required this.shiftSlot,
    required this.status,
    required this.rate,
  });

  final String workSiteId;
  final ShiftSlot shiftSlot;
  final AttendanceStatus status;
  final ResolvedDailyRate rate;
}

class CentralDailyAttendance {
  const CentralDailyAttendance({
    required this.dayStatus,
    required this.totalFractionBp,
    required this.totalCustomerChargePaise,
    required this.totalWorkerEarningPaise,
    required this.totalCommissionPaise,
  });

  final AttendanceStatus dayStatus;
  final int totalFractionBp; // 0, 50, or 100
  final int totalCustomerChargePaise;
  final int totalWorkerEarningPaise;
  final int totalCommissionPaise;
}

/// Validates multi-site worker assignments and combines split-shift entries
/// into ONE central register record so workers are never double-paid.
class SplitShiftCalculator {
  const SplitShiftCalculator._();

  static int plannedFractionBpForSlot(ShiftSlot slot) =>
      slot == ShiftSlot.fullDay ? 100 : 50;

  /// Throws [ArgumentError] if adding [newSlot] overlaps an existing active shift
  /// or pushes total daily fraction past `100` basis points (`1.00` day).
  static void validateAssignment({
    required List<ShiftSlot> existingActiveSlots,
    required ShiftSlot newSlot,
  }) {
    if (existingActiveSlots.contains(newSlot)) {
      throw ArgumentError('Worker is already assigned for this shift.');
    }
    if (existingActiveSlots.contains(ShiftSlot.fullDay) ||
        (newSlot == ShiftSlot.fullDay && existingActiveSlots.isNotEmpty)) {
      throw ArgumentError(
        'Worker already has a conflicting assignment on this date.',
      );
    }

    var totalBp = plannedFractionBpForSlot(newSlot);
    for (final slot in existingActiveSlots) {
      totalBp += plannedFractionBpForSlot(slot);
    }
    if (totalBp > 100) {
      throw ArgumentError('Daily assignment fraction cannot exceed 1.00.');
    }
  }

  /// Combines 1 or 2 site allocations into one daily central register total.
  static CentralDailyAttendance combineDailyAllocations({
    required List<SiteAllocationInput> allocations,
    HalfDayConfig halfDayConfig = const HalfDayConfig(),
  }) {
    final seenSlots = <ShiftSlot>{};
    var totalFractionBp = 0;
    var totalCustomer = 0;
    var totalWorker = 0;

    for (final alloc in allocations) {
      if (!seenSlots.add(alloc.shiftSlot)) {
        throw ArgumentError('Duplicate shift slot in daily attendance.');
      }

      // Split-shift morning/afternoon slot contributes at most 0.5 day each.
      final effectiveStatus = (alloc.shiftSlot != ShiftSlot.fullDay &&
              alloc.status == AttendanceStatus.present)
          ? AttendanceStatus.halfDay
          : alloc.status;

      final result = WageCalculator.calculate(
        rate: alloc.rate,
        status: effectiveStatus,
        halfDayConfig: halfDayConfig,
      );

      totalFractionBp += result.workFractionBp;
      totalCustomer += result.customerChargePaise;
      totalWorker += result.workerEarningPaise;
    }

    if (totalFractionBp > 100) {
      throw ArgumentError('Combined daily attendance cannot exceed 1.00 day.');
    }

    final dayStatus = switch (totalFractionBp) {
      >= 100 => AttendanceStatus.present,
      >= 50 => AttendanceStatus.halfDay,
      _ => AttendanceStatus.absent,
    };

    return CentralDailyAttendance(
      dayStatus: dayStatus,
      totalFractionBp: totalFractionBp,
      totalCustomerChargePaise: totalCustomer,
      totalWorkerEarningPaise: totalWorker,
      totalCommissionPaise: totalCustomer - totalWorker,
    );
  }
}
