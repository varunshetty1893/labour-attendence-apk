import 'package:flutter_test/flutter_test.dart';
import 'package:paint_track/core/constants/app_enums.dart';
import 'package:paint_track/core/domain/commission_calculator.dart';
import 'package:paint_track/core/domain/settlement_calculator.dart';
import 'package:paint_track/core/domain/split_shift_calculator.dart';
import 'package:paint_track/core/domain/wage_calculator.dart';

void main() {
  group('WageCalculator (U-01..U-08, U-20)', () {
    test('U-01 full-day wage and commission', () {
      final res = WageCalculator.calculate(
        rate: const ResolvedDailyRate(
          customerRatePaise: 95000,
          workerRatePaise: 85000,
        ),
        status: AttendanceStatus.present,
      );
      expect(res.customerChargePaise, 95000);
      expect(res.workerEarningPaise, 85000);
      expect(res.commissionPaise, 10000);
      expect(res.workFractionBp, 100);
    });

    test('U-02 half-day 50% even amount', () {
      final res = WageCalculator.calculate(
        rate: const ResolvedDailyRate(
          customerRatePaise: 95000,
          workerRatePaise: 85000,
        ),
        status: AttendanceStatus.halfDay,
      );
      expect(res.customerChargePaise, 47500);
      expect(res.workerEarningPaise, 42500);
      expect(res.commissionPaise, 5000);
      expect(res.workFractionBp, 50);
    });

    test('U-03 half-day 50% odd rupee rounding', () {
      const rate = ResolvedDailyRate(
        customerRatePaise: 95100,
        workerRatePaise: 85100,
      );
      final roundedRe = WageCalculator.calculate(
        rate: rate,
        status: AttendanceStatus.halfDay,
        halfDayConfig: const HalfDayConfig(roundingUnitPaise: 100),
      );
      expect(roundedRe.customerChargePaise, 47600);
      expect(roundedRe.workerEarningPaise, 42600);
      expect(roundedRe.commissionPaise, 5000);

      final exactPaise = WageCalculator.calculate(
        rate: rate,
        status: AttendanceStatus.halfDay,
        halfDayConfig: const HalfDayConfig(roundingUnitPaise: 1),
      );
      expect(exactPaise.customerChargePaise, 47550);
      expect(exactPaise.workerEarningPaise, 42550);
      expect(exactPaise.commissionPaise, 5000);
    });

    test('U-04 half-day custom 60% setting', () {
      final res = WageCalculator.calculate(
        rate: const ResolvedDailyRate(
          customerRatePaise: 100000,
          workerRatePaise: 80000,
        ),
        status: AttendanceStatus.halfDay,
        halfDayConfig: const HalfDayConfig(percent: 60),
      );
      expect(res.customerChargePaise, 60000);
      expect(res.workerEarningPaise, 48000);
      expect(res.commissionPaise, 12000);
    });

    test('U-05 absent day yields zero', () {
      final res = WageCalculator.calculate(
        rate: const ResolvedDailyRate(
          customerRatePaise: 95000,
          workerRatePaise: 85000,
        ),
        status: AttendanceStatus.absent,
      );
      expect(res.customerChargePaise, 0);
      expect(res.workerEarningPaise, 0);
      expect(res.commissionPaise, 0);
      expect(res.workFractionBp, 0);
    });

    test('U-06 negative commission is rejected', () {
      expect(
        () => WageCalculator.validateRates(
          customerRatePaise: 80000,
          workerRatePaise: 85000,
        ),
        throwsArgumentError,
      );
    });

    test('U-08 project-specific rate override precedence', () {
      final siteOverride = WageCalculator.resolveRate(
        workerDefaultCustomerRatePaise: 95000,
        workerDefaultWorkerRatePaise: 85000,
        workSiteCustomerRateOverridePaise: 100000,
      );
      expect(siteOverride.customerRatePaise, 100000);
      expect(siteOverride.workerRatePaise, 85000);
      expect(siteOverride.commissionRatePaise, 15000);

      final assignOverride = WageCalculator.resolveRate(
        workerDefaultCustomerRatePaise: 95000,
        workerDefaultWorkerRatePaise: 85000,
        workSiteCustomerRateOverridePaise: 100000,
        assignmentCustomerRateOverridePaise: 105000,
        assignmentWorkerRateOverridePaise: 90000,
      );
      expect(assignOverride.customerRatePaise, 105000);
      expect(assignOverride.workerRatePaise, 90000);
      expect(assignOverride.commissionRatePaise, 15000);
    });
  });

  group('SplitShiftCalculator (U-09..U-13)', () {
    test('U-10 duplicate full-day assignment is blocked', () {
      expect(
        () => SplitShiftCalculator.validateAssignment(
          existingActiveSlots: [ShiftSlot.fullDay],
          newSlot: ShiftSlot.fullDay,
        ),
        throwsArgumentError,
      );
      expect(
        () => SplitShiftCalculator.validateAssignment(
          existingActiveSlots: [ShiftSlot.morning],
          newSlot: ShiftSlot.afternoon,
        ),
        returnsNormally,
      );
    });

    test('U-11 split-shift combines morning & afternoon without double-pay', () {
      final day = SplitShiftCalculator.combineDailyAllocations(
        allocations: const [
          SiteAllocationInput(
            workSiteId: 'ali',
            shiftSlot: ShiftSlot.morning,
            status: AttendanceStatus.present,
            rate: ResolvedDailyRate(
              customerRatePaise: 95000,
              workerRatePaise: 85000,
            ),
          ),
          SiteAllocationInput(
            workSiteId: 'mohammed',
            shiftSlot: ShiftSlot.afternoon,
            status: AttendanceStatus.present,
            rate: ResolvedDailyRate(
              customerRatePaise: 100000,
              workerRatePaise: 85000,
            ),
          ),
        ],
      );
      expect(day.dayStatus, AttendanceStatus.present);
      expect(day.totalFractionBp, 100);
      expect(day.totalWorkerEarningPaise, 85000);
      expect(day.totalCustomerChargePaise, 97500);
      expect(day.totalCommissionPaise, 12500);
    });

    test('U-12 morning present + afternoon absent equals half-day', () {
      final day = SplitShiftCalculator.combineDailyAllocations(
        allocations: const [
          SiteAllocationInput(
            workSiteId: 'ali',
            shiftSlot: ShiftSlot.morning,
            status: AttendanceStatus.present,
            rate: ResolvedDailyRate(
              customerRatePaise: 95000,
              workerRatePaise: 85000,
            ),
          ),
          SiteAllocationInput(
            workSiteId: 'mohammed',
            shiftSlot: ShiftSlot.afternoon,
            status: AttendanceStatus.absent,
            rate: ResolvedDailyRate(
              customerRatePaise: 100000,
              workerRatePaise: 85000,
            ),
          ),
        ],
      );
      expect(day.dayStatus, AttendanceStatus.halfDay);
      expect(day.totalFractionBp, 50);
      expect(day.totalWorkerEarningPaise, 42500);
      expect(day.totalCommissionPaise, 5000);
    });
  });

  group('SettlementCalculator (U-14..U-20, U-22)', () {
    final rameshWeek = [
      const DayAttendanceEntry(
        workDateIso: '2026-12-14',
        dayStatus: AttendanceStatus.present,
        workerEarningPaise: 85000,
      ),
      const DayAttendanceEntry(
        workDateIso: '2026-12-15',
        dayStatus: AttendanceStatus.present,
        workerEarningPaise: 85000,
      ),
      const DayAttendanceEntry(
        workDateIso: '2026-12-16',
        dayStatus: AttendanceStatus.halfDay,
        workerEarningPaise: 42500,
      ),
      const DayAttendanceEntry(
        workDateIso: '2026-12-17',
        dayStatus: AttendanceStatus.present,
        workerEarningPaise: 85000,
      ),
      const DayAttendanceEntry(
        workDateIso: '2026-12-18',
        dayStatus: AttendanceStatus.present,
        workerEarningPaise: 85000,
      ),
      const DayAttendanceEntry(
        workDateIso: '2026-12-19',
        dayStatus: AttendanceStatus.absent,
        workerEarningPaise: 0,
      ),
    ];

    test('U-14 Ramesh spec example: ₹3,825 - ₹500 advance = ₹3,325 payable', () {
      final res = SettlementCalculator.calculate(
        dailyRecords: rameshWeek,
        unappliedAdvancesPaise: 50000,
        previousPaymentsPaise: 0,
      );
      expect(res.fullDays, 4);
      expect(res.halfDays, 1);
      expect(res.absentDays, 1);
      expect(res.grossEarningsPaise, 382500);
      expect(res.advanceDeductedPaise, 50000);
      expect(res.advanceCarryForwardPaise, 0);
      expect(res.netPayablePaise, 332500);
      expect(res.status, PaymentStatus.pending);
    });

    test('U-15 advance exceeding earnings carries forward cleanly', () {
      final res = SettlementCalculator.calculate(
        dailyRecords: const [
          DayAttendanceEntry(
            workDateIso: '2026-12-14',
            dayStatus: AttendanceStatus.present,
            workerEarningPaise: 85000,
          ),
          DayAttendanceEntry(
            workDateIso: '2026-12-15',
            dayStatus: AttendanceStatus.present,
            workerEarningPaise: 85000,
          ),
        ],
        unappliedAdvancesPaise: 200000,
        previousPaymentsPaise: 0,
      );
      expect(res.grossEarningsPaise, 170000);
      expect(res.advanceDeductedPaise, 170000);
      expect(res.advanceCarryForwardPaise, 30000);
      expect(res.netPayablePaise, 0);
      expect(res.status, PaymentStatus.paid);
    });

    test('U-17 multiple partial payments track PARTIALLY PAID then PAID', () {
      final partial = SettlementCalculator.calculate(
        dailyRecords: rameshWeek,
        unappliedAdvancesPaise: 50000,
        previousPaymentsPaise: 200000,
      );
      expect(partial.netPayablePaise, 132500);
      expect(partial.status, PaymentStatus.partiallyPaid);

      final settled = SettlementCalculator.calculate(
        dailyRecords: rameshWeek,
        unappliedAdvancesPaise: 50000,
        previousPaymentsPaise: 332500,
      );
      expect(settled.netPayablePaise, 0);
      expect(settled.status, PaymentStatus.paid);
    });

    test('U-18 overpayment is blocked', () {
      expect(
        () => SettlementCalculator.validatePaymentAmount(
          amountPaise: 150000,
          netPayablePaise: 132500,
        ),
        throwsArgumentError,
      );
    });

    test('U-20 historical rates preserved across mid-week raise', () {
      final weekWithRaise = [
        ...List.generate(
          3,
          (i) => DayAttendanceEntry(
            workDateIso: '2026-12-1${4 + i}',
            dayStatus: AttendanceStatus.present,
            workerEarningPaise: 85000,
          ),
        ),
        ...List.generate(
          3,
          (i) => DayAttendanceEntry(
            workDateIso: '2026-12-1${7 + i}',
            dayStatus: AttendanceStatus.present,
            workerEarningPaise: 90000,
          ),
        ),
      ];
      final res = SettlementCalculator.calculate(
        dailyRecords: weekWithRaise,
        unappliedAdvancesPaise: 0,
        previousPaymentsPaise: 0,
      );
      expect(res.grossEarningsPaise, 525000);
    });
  });

  group('CommissionCalculator (U-21)', () {
    test('excludes absent days and groups by site accurately', () {
      final entries = [
        ...List.generate(
          10,
          (i) => CommissionEntry(
            workDateIso: '2026-12-${10 + i}',
            workSiteId: 'ali',
            workerId: 'w1',
            status: AttendanceStatus.present,
            customerChargePaise: 95000,
            workerEarningPaise: 85000,
          ),
        ),
        const CommissionEntry(
          workDateIso: '2026-12-20',
          workSiteId: 'ali',
          workerId: 'w1',
          status: AttendanceStatus.absent,
          customerChargePaise: 95000,
          workerEarningPaise: 85000,
        ),
      ];

      final summary = CommissionCalculator.summarize(entries);
      expect(summary.totalProjectLabourChargePaise, 950000);
      expect(summary.totalWorkerPaymentsPaise, 850000);
      expect(summary.contractorCommissionPaise, 100000);
      expect(CommissionCalculator.groupBySite(entries)['ali']!.contractorCommissionPaise, 100000);
    });
  });
}
