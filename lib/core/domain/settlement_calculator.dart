import 'dart:math' as math;
import '../constants/app_enums.dart';

class SettlementCalculation {
  const SettlementCalculation({
    required this.fullDays,
    required this.halfDays,
    required this.absentDays,
    required this.grossEarningsPaise,
    required this.advanceDeductedPaise,
    required this.advanceCarryForwardPaise,
    required this.previousPaymentsPaise,
    required this.netPayablePaise,
    required this.status,
  });

  final int fullDays;
  final int halfDays;
  final int absentDays;
  final int grossEarningsPaise;
  final int advanceDeductedPaise;
  final int advanceCarryForwardPaise;
  final int previousPaymentsPaise;
  final int netPayablePaise;
  final PaymentStatus status;
}

class DayAttendanceEntry {
  const DayAttendanceEntry({
    required this.workDateIso,
    required this.dayStatus,
    required this.workerEarningPaise,
  });

  final String workDateIso;
  final AttendanceStatus dayStatus;
  final int workerEarningPaise;
}

/// Pure Dart weekly salary settlement calculator (aggregates across ALL work sites).
class SettlementCalculator {
  const SettlementCalculator._();

  static SettlementCalculation calculate({
    required List<DayAttendanceEntry> dailyRecords,
    required int unappliedAdvancesPaise,
    required int previousPaymentsPaise,
  }) {
    var fullDays = 0;
    var halfDays = 0;
    var absentDays = 0;
    var grossEarnings = 0;

    // Deduplicate by workDateIso defensively to guarantee zero double-pay.
    final seenDates = <String>{};
    for (final rec in dailyRecords) {
      if (!seenDates.add(rec.workDateIso)) {
        throw ArgumentError('Duplicate attendance record for ${rec.workDateIso}');
      }
      switch (rec.dayStatus) {
        case AttendanceStatus.present:
          fullDays++;
        case AttendanceStatus.halfDay:
          halfDays++;
        case AttendanceStatus.oneAndHalfDay:
          fullDays++;
          halfDays++;
        case AttendanceStatus.absent:
          absentDays++;
      }
      grossEarnings += rec.workerEarningPaise;
    }

    final remainingAfterPrevPayments =
        math.max(0, grossEarnings - previousPaymentsPaise);
    final advanceDeducted =
        math.min(remainingAfterPrevPayments, math.max(0, unappliedAdvancesPaise));
    final advanceCarryForward =
        math.max(0, unappliedAdvancesPaise - advanceDeducted);
    final netPayable =
        math.max(0, remainingAfterPrevPayments - advanceDeducted);

    final PaymentStatus status;
    if (netPayable == 0) {
      status = PaymentStatus.paid;
    } else if (previousPaymentsPaise > 0) {
      status = PaymentStatus.partiallyPaid;
    } else {
      status = PaymentStatus.pending;
    }

    return SettlementCalculation(
      fullDays: fullDays,
      halfDays: halfDays,
      absentDays: absentDays,
      grossEarningsPaise: grossEarnings,
      advanceDeductedPaise: advanceDeducted,
      advanceCarryForwardPaise: advanceCarryForward,
      previousPaymentsPaise: previousPaymentsPaise,
      netPayablePaise: netPayable,
      status: status,
    );
  }

  /// Guards against zero/negative or accidental overpayment.
  static void validatePaymentAmount({
    required int amountPaise,
    required int netPayablePaise,
  }) {
    if (amountPaise <= 0) {
      throw ArgumentError('Payment amount must be greater than zero.');
    }
    if (amountPaise > netPayablePaise) {
      throw ArgumentError('Payment cannot exceed remaining pending amount.');
    }
  }
}
