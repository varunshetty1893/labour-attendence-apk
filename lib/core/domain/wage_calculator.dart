import '../constants/app_enums.dart';

/// Resolved daily rates (integer paise) before attendance fraction is applied.
class ResolvedDailyRate {
  const ResolvedDailyRate({
    required this.customerRatePaise,
    required this.workerRatePaise,
  }) : assert(customerRatePaise >= 0),
       assert(workerRatePaise >= 0);

  final int customerRatePaise;
  final int workerRatePaise;

  int get commissionRatePaise => customerRatePaise - workerRatePaise;
}

/// Settings governing half-day calculation (mirrors `profiles` columns).
class HalfDayConfig {
  const HalfDayConfig({
    this.method = HalfDayMethod.percent,
    this.percent = 50,
    this.fixedWorkerPaise,
    this.roundingUnitPaise = 100, // nearest ₹1 by default
  });

  final HalfDayMethod method;
  final int percent;
  final int? fixedWorkerPaise;
  final int roundingUnitPaise;

  String get snapshotLabel => method == HalfDayMethod.percent
      ? 'percent:$percent:round$roundingUnitPaise'
      : 'fixed:${fixedWorkerPaise ?? 0}:round$roundingUnitPaise';
}

/// Calculated amounts for a single attendance allocation (integer paise).
class WageCalculationResult {
  const WageCalculationResult({
    required this.customerChargePaise,
    required this.workerEarningPaise,
    required this.commissionPaise,
    required this.workFractionBp,
  });

  final int customerChargePaise;
  final int workerEarningPaise;
  final int commissionPaise;
  final int workFractionBp; // 0, 50, or 100
}

/// Pure Dart wage, commission, rate-precedence, and half-day calculator.
class WageCalculator {
  const WageCalculator._();

  /// Enforces Assumption A4: customer rate must not be below worker payment.
  static void validateRates({
    required int customerRatePaise,
    required int workerRatePaise,
  }) {
    if (customerRatePaise < 0 || workerRatePaise < 0) {
      throw ArgumentError('Rates cannot be negative.');
    }
    if (customerRatePaise < workerRatePaise) {
      throw ArgumentError(
        'Customer rate cannot be less than worker payment.',
      );
    }
  }

  /// Rate precedence:
  ///   1. Assignment-specific override
  ///   2. Work-site customer rate override (customer rate only)
  ///   3. Worker default rate
  static ResolvedDailyRate resolveRate({
    required int workerDefaultCustomerRatePaise,
    required int workerDefaultWorkerRatePaise,
    int? workSiteCustomerRateOverridePaise,
    int? assignmentCustomerRateOverridePaise,
    int? assignmentWorkerRateOverridePaise,
  }) {
    final customer = assignmentCustomerRateOverridePaise ??
        workSiteCustomerRateOverridePaise ??
        workerDefaultCustomerRatePaise;
    final worker =
        assignmentWorkerRateOverridePaise ?? workerDefaultWorkerRatePaise;

    validateRates(
      customerRatePaise: customer,
      workerRatePaise: worker,
    );
    return ResolvedDailyRate(
      customerRatePaise: customer,
      workerRatePaise: worker,
    );
  }

  /// Half-up rounding to the configured [unitPaise] (e.g. 1, 100, or 500).
  static int roundToUnit(int valuePaise, int unitPaise) {
    if (unitPaise <= 1) return valuePaise;
    final rem = valuePaise % unitPaise;
    if (rem * 2 >= unitPaise) {
      return valuePaise + (unitPaise - rem);
    }
    return valuePaise - rem;
  }

  static int _applyPercent(int ratePaise, int percent, int roundingUnitPaise) {
    final raw = (ratePaise * percent) / 100.0;
    return roundToUnit(raw.round(), roundingUnitPaise);
  }

  /// Calculates daily customer charge, worker earning, and contractor commission.
  static WageCalculationResult calculate({
    required ResolvedDailyRate rate,
    required AttendanceStatus status,
    HalfDayConfig halfDayConfig = const HalfDayConfig(),
  }) {
    switch (status) {
      case AttendanceStatus.absent:
        return const WageCalculationResult(
          customerChargePaise: 0,
          workerEarningPaise: 0,
          commissionPaise: 0,
          workFractionBp: 0,
        );
      case AttendanceStatus.present:
        return WageCalculationResult(
          customerChargePaise: rate.customerRatePaise,
          workerEarningPaise: rate.workerRatePaise,
          commissionPaise: rate.customerRatePaise - rate.workerRatePaise,
          workFractionBp: 100,
        );
      case AttendanceStatus.halfDay:
        final customerCharge = _applyPercent(
          rate.customerRatePaise,
          halfDayConfig.percent,
          halfDayConfig.roundingUnitPaise,
        );
        final workerEarning = halfDayConfig.method == HalfDayMethod.fixedAmount &&
                halfDayConfig.fixedWorkerPaise != null
            ? halfDayConfig.fixedWorkerPaise!
            : _applyPercent(
                rate.workerRatePaise,
                halfDayConfig.percent,
                halfDayConfig.roundingUnitPaise,
              );
        return WageCalculationResult(
          customerChargePaise: customerCharge,
          workerEarningPaise: workerEarning,
          commissionPaise: customerCharge - workerEarning,
          workFractionBp: 50,
        );
      case AttendanceStatus.oneAndHalfDay:
        final halfCustomer = _applyPercent(
          rate.customerRatePaise,
          halfDayConfig.percent,
          halfDayConfig.roundingUnitPaise,
        );
        final halfWorker = halfDayConfig.method == HalfDayMethod.fixedAmount &&
                halfDayConfig.fixedWorkerPaise != null
            ? halfDayConfig.fixedWorkerPaise!
            : _applyPercent(
                rate.workerRatePaise,
                halfDayConfig.percent,
                halfDayConfig.roundingUnitPaise,
              );
        final totalCustomer = rate.customerRatePaise + halfCustomer;
        final totalWorker = rate.workerRatePaise + halfWorker;
        return WageCalculationResult(
          customerChargePaise: totalCustomer,
          workerEarningPaise: totalWorker,
          commissionPaise: totalCustomer - totalWorker,
          workFractionBp: 150,
        );
    }
  }
}
