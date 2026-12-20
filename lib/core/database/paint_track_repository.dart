import 'dart:convert';
import 'package:drift/drift.dart';
import '../constants/app_enums.dart';
import '../domain/commission_calculator.dart';
import '../domain/settlement_calculator.dart';
import '../domain/split_shift_calculator.dart';
import '../domain/wage_calculator.dart';
import '../utils/date_utils.dart';
import 'app_database.dart';

/// Offline-first repository backed by Drift (SQLite).
/// Every write commits locally inside an atomic SQLite transaction,
/// appends an audit log where required, and enqueues an idempotent
/// mutation in `sync_queue_entries` for background/manual Supabase sync.
class PaintTrackRepository {
  PaintTrackRepository(this.db);

  final AppDatabase db;

  String _nowUtcIso() => DateTime.now().toUtc().toIso8601String();

  Future<void> _enqueueMutation({
    required String clientMutationId,
    required String targetTable,
    required String entityId,
    required String operation,
    required Map<String, dynamic> payload,
  }) async {
    await db.into(db.syncQueueEntries).insert(
          SyncQueueEntriesCompanion.insert(
            id: clientMutationId,
            clientMutationId: clientMutationId,
            targetTable: targetTable,
            entityId: entityId,
            operation: operation,
            payloadJson: jsonEncode(payload),
            createdAt: _nowUtcIso(),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  // ---------------------------------------------------------------------------
  // Preferences & Sync Counts
  // ---------------------------------------------------------------------------

  Stream<int> watchPendingSyncCount() {
    final query = db.select(db.syncQueueEntries)
      ..where((t) => t.status.isIn(['queued', 'in_flight']));
    return query.watch().map((rows) => rows.length);
  }

  Stream<int> watchFailedSyncCount() {
    final query = db.select(db.syncQueueEntries)
      ..where((t) => t.status.equals('failed'));
    return query.watch().map((rows) => rows.length);
  }

  // ---------------------------------------------------------------------------
  // Workers & Rate History
  // ---------------------------------------------------------------------------

  Stream<List<Worker>> watchWorkers(
    String contractorId, {
    bool? isActive,
  }) {
    final query = db.select(db.workers)
      ..where((t) => t.contractorId.equals(contractorId))
      ..orderBy([(t) => OrderingTerm.asc(t.fullName)]);
    if (isActive != null) {
      query.where((t) => t.isActive.equals(isActive));
    }
    return query.watch();
  }

  Future<Worker?> getWorkerById(String workerId) {
    return (db.select(db.workers)..where((t) => t.id.equals(workerId)))
        .getSingleOrNull();
  }

  /// Returns true if the worker has any attendance, assignment, advance, or payment history.
  Future<bool> workerHasHistory(String contractorId, String workerId) async {
    final att = await (db.select(db.attendanceRecords)
          ..where((t) =>
              t.contractorId.equals(contractorId) & t.workerId.equals(workerId))
          ..limit(1))
        .get();
    if (att.isNotEmpty) return true;

    final assign = await (db.select(db.siteAssignments)
          ..where((t) =>
              t.contractorId.equals(contractorId) & t.workerId.equals(workerId))
          ..limit(1))
        .get();
    if (assign.isNotEmpty) return true;

    final adv = await (db.select(db.workerAdvances)
          ..where((t) =>
              t.contractorId.equals(contractorId) & t.workerId.equals(workerId))
          ..limit(1))
        .get();
    if (adv.isNotEmpty) return true;

    final pay = await (db.select(db.workerPayments)
          ..where((t) =>
              t.contractorId.equals(contractorId) & t.workerId.equals(workerId))
          ..limit(1))
        .get();
    return pay.isNotEmpty;
  }

  /// Safely archives/deactivates a worker without breaking foreign keys or
  /// historical wage/commission reports, and records an audit log + sync mutation.
  Future<void> archiveWorkerSafely({
    required String contractorId,
    required String workerId,
    required String mutationId,
    required String auditId,
    required String reason,
  }) async {
    final existing = await getWorkerById(workerId);
    if (existing == null) return;
    final nowIso = _nowUtcIso();
    final newVersion = existing.version + 1;

    await db.transaction(() async {
      await (db.update(db.workers)..where((t) => t.id.equals(workerId))).write(
        WorkersCompanion(
          isActive: const Value(false),
          version: Value(newVersion),
          updatedAt: Value(nowIso),
          syncStatus: const Value('pending'),
        ),
      );

      await _enqueueMutation(
        clientMutationId: mutationId,
        targetTable: 'workers',
        entityId: workerId,
        operation: 'upsert',
        payload: {
          'id': existing.id,
          'contractor_id': existing.contractorId,
          'worker_code': existing.workerCode,
          'full_name': existing.fullName,
          'phone': existing.phone,
          'worker_type': existing.workerType,
          'customer_rate_paise': existing.customerRatePaise,
          'worker_rate_paise': existing.workerRatePaise,
          'joined_date': existing.joinedDate,
          'is_active': false,
          'version': newVersion,
          'updated_at': nowIso,
        },
      );

      await db.into(db.auditLogs).insert(
            AuditLogsCompanion.insert(
              id: auditId,
              contractorId: contractorId,
              entityType: 'worker',
              entityId: workerId,
              action: 'archive',
              beforeDataJson: Value(jsonEncode({'is_active': existing.isActive})),
              afterDataJson: Value(jsonEncode({'is_active': false})),
              reason: Value(reason),
              createdAt: nowIso,
              syncStatus: const Value('pending'),
            ),
          );

      await _enqueueMutation(
        clientMutationId: '${mutationId}_audit',
        targetTable: 'audit_logs',
        entityId: auditId,
        operation: 'insert',
        payload: {
          'id': auditId,
          'contractor_id': contractorId,
          'entity_type': 'worker',
          'entity_id': workerId,
          'action': 'archive',
          'before_data': {'is_active': existing.isActive},
          'after_data': {'is_active': false},
          'reason': reason,
          'created_at': nowIso,
        },
      );
    });
  }

  Future<String> _nextWorkerCode(String contractorId) async {
    final existing = await (db.select(db.workers)
          ..where((t) => t.contractorId.equals(contractorId)))
        .get();
    final nextNum = existing.length + 1;
    return 'PT-${nextNum.toString().padLeft(3, '0')}';
  }

  Future<void> saveWorker({
    required String id,
    required String contractorId,
    required String fullName,
    String? phone,
    required WorkerType workerType,
    required int customerRatePaise,
    required int workerRatePaise,
    required bool isActive,
    required bool isNew,
    required String mutationId,
    required String rateHistoryId,
    required String auditId,
  }) async {
    WageCalculator.validateRates(
      customerRatePaise: customerRatePaise,
      workerRatePaise: workerRatePaise,
    );
    final commissionPaise = customerRatePaise - workerRatePaise;
    final nowIso = _nowUtcIso();
    final todayIso = AppDateUtils.toIsoDate(DateTime.now());
    final typeStr = workerType == WorkerType.painter ? 'painter' : 'helper';

    await db.transaction(() async {
      final existing = await getWorkerById(id);
      final workerCode = existing?.workerCode ?? await _nextWorkerCode(contractorId);
      final joinedDate = existing?.joinedDate ?? todayIso;
      final newVersion = (existing?.version ?? 0) + 1;

      await db.into(db.workers).insertOnConflictUpdate(
            WorkersCompanion.insert(
              id: id,
              contractorId: contractorId,
              workerCode: workerCode,
              fullName: fullName.trim(),
              phone: Value(phone?.trim().isEmpty == true ? null : phone?.trim()),
              workerType: typeStr,
              customerRatePaise: customerRatePaise,
              workerRatePaise: workerRatePaise,
              commissionRatePaise: commissionPaise,
              joinedDate: joinedDate,
              isActive: Value(isActive),
              version: Value(newVersion),
              createdAt: existing?.createdAt ?? nowIso,
              updatedAt: nowIso,
              syncStatus: const Value('pending'),
            ),
          );

      await _enqueueMutation(
        clientMutationId: mutationId,
        targetTable: 'workers',
        entityId: id,
        operation: 'upsert',
        payload: {
          'id': id,
          'contractor_id': contractorId,
          'worker_code': workerCode,
          'full_name': fullName.trim(),
          'phone': phone?.trim().isEmpty == true ? null : phone?.trim(),
          'worker_type': typeStr,
          'customer_rate_paise': customerRatePaise,
          'worker_rate_paise': workerRatePaise,
          'joined_date': joinedDate,
          'is_active': isActive,
          'version': newVersion,
          'updated_at': nowIso,
        },
      );

      final ratesChanged = existing == null ||
          existing.customerRatePaise != customerRatePaise ||
          existing.workerRatePaise != workerRatePaise;

      if (ratesChanged) {
        await db.into(db.workerRateHistories).insert(
              WorkerRateHistoriesCompanion.insert(
                id: rateHistoryId,
                contractorId: contractorId,
                workerId: id,
                customerRatePaise: customerRatePaise,
                workerRatePaise: workerRatePaise,
                commissionRatePaise: commissionPaise,
                effectiveFrom: todayIso,
                reason: Value(existing == null ? 'Initial rate' : 'Rate updated'),
                createdAt: nowIso,
                updatedAt: nowIso,
                syncStatus: const Value('pending'),
              ),
            );

        await _enqueueMutation(
          clientMutationId: '${mutationId}_rh',
          targetTable: 'worker_rate_history',
          entityId: rateHistoryId,
          operation: 'insert',
          payload: {
            'id': rateHistoryId,
            'contractor_id': contractorId,
            'worker_id': id,
            'customer_rate_paise': customerRatePaise,
            'worker_rate_paise': workerRatePaise,
            'commission_rate_paise': commissionPaise,
            'effective_from': todayIso,
            'reason': existing == null ? 'Initial rate' : 'Rate updated',
            'created_at': nowIso,
            'updated_at': nowIso,
          },
        );
      }

      if (existing != null) {
        await db.into(db.auditLogs).insert(
              AuditLogsCompanion.insert(
                id: auditId,
                contractorId: contractorId,
                entityType: 'worker',
                entityId: id,
                action: 'update',
                beforeDataJson: Value(jsonEncode({
                  'customer_rate_paise': existing.customerRatePaise,
                  'worker_rate_paise': existing.workerRatePaise,
                  'is_active': existing.isActive,
                })),
                afterDataJson: Value(jsonEncode({
                  'customer_rate_paise': customerRatePaise,
                  'worker_rate_paise': workerRatePaise,
                  'is_active': isActive,
                })),
                createdAt: nowIso,
                syncStatus: const Value('pending'),
              ),
            );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Customers & Work Sites
  // ---------------------------------------------------------------------------

  Stream<List<Customer>> watchCustomers(String contractorId) {
    return (db.select(db.customers)
          ..where((t) => t.contractorId.equals(contractorId))
          ..orderBy([(t) => OrderingTerm.asc(t.fullName)]))
        .watch();
  }

  Future<void> saveCustomer({
    required String id,
    required String contractorId,
    required String fullName,
    String? phone,
    String? notes,
    required String mutationId,
  }) async {
    final nowIso = _nowUtcIso();
    await db.transaction(() async {
      await db.into(db.customers).insertOnConflictUpdate(
            CustomersCompanion.insert(
              id: id,
              contractorId: contractorId,
              fullName: fullName.trim(),
              phone: Value(phone?.trim().isEmpty == true ? null : phone?.trim()),
              notes: Value(notes?.trim().isEmpty == true ? null : notes?.trim()),
              createdAt: nowIso,
              updatedAt: nowIso,
              syncStatus: const Value('pending'),
            ),
          );
      await _enqueueMutation(
        clientMutationId: mutationId,
        targetTable: 'customers',
        entityId: id,
        operation: 'upsert',
        payload: {
          'id': id,
          'contractor_id': contractorId,
          'full_name': fullName.trim(),
          'phone': phone?.trim().isEmpty == true ? null : phone?.trim(),
          'notes': notes?.trim().isEmpty == true ? null : notes?.trim(),
          'is_active': true,
          'version': 1,
          'updated_at': nowIso,
        },
      );
    });
  }

  Stream<List<WorkSite>> watchWorkSites(
    String contractorId, {
    String? status,
  }) {
    final query = db.select(db.workSites)
      ..where((t) => t.contractorId.equals(contractorId))
      ..orderBy([(t) => OrderingTerm.desc(t.startDate)]);
    if (status != null) {
      query.where((t) => t.status.equals(status));
    }
    return query.watch();
  }

  Future<void> saveWorkSite({
    required String id,
    required String contractorId,
    required String customerId,
    required String siteName,
    String? address,
    required String startDateIso,
    String? endDateIso,
    int? overrideCustomerRatePaise,
    required String mutationId,
  }) async {
    final nowIso = _nowUtcIso();
    await db.transaction(() async {
      await db.into(db.workSites).insertOnConflictUpdate(
            WorkSitesCompanion.insert(
              id: id,
              contractorId: contractorId,
              customerId: customerId,
              siteName: siteName.trim(),
              address: Value(
                address?.trim().isEmpty == true ? null : address?.trim(),
              ),
              startDate: startDateIso,
              endDate: Value(endDateIso),
              overrideCustomerRatePaise: Value(overrideCustomerRatePaise),
              createdAt: nowIso,
              updatedAt: nowIso,
              syncStatus: const Value('pending'),
            ),
          );
      await _enqueueMutation(
        clientMutationId: mutationId,
        targetTable: 'work_sites',
        entityId: id,
        operation: 'upsert',
        payload: {
          'id': id,
          'contractor_id': contractorId,
          'customer_id': customerId,
          'site_name': siteName.trim(),
          'address': address?.trim().isEmpty == true ? null : address?.trim(),
          'start_date': startDateIso,
          'end_date': endDateIso,
          'status': 'active',
          'override_customer_rate_paise': overrideCustomerRatePaise,
          'version': 1,
          'updated_at': nowIso,
        },
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Site Assignments (with Overlap & Split-Shift Validation)
  // ---------------------------------------------------------------------------

  Stream<List<SiteAssignment>> watchAssignmentsForSiteDate({
    required String contractorId,
    required String workSiteId,
    required String dateIso,
  }) {
    return (db.select(db.siteAssignments)
          ..where((t) =>
              t.contractorId.equals(contractorId) &
              t.workSiteId.equals(workSiteId) &
              t.assignmentDate.equals(dateIso) &
              t.isActive.equals(true)))
        .watch();
  }

  Future<void> assignWorkerToSite({
    required String id,
    required String contractorId,
    required String workSiteId,
    required String workerId,
    required String dateIso,
    required ShiftSlot slot,
    required String mutationId,
  }) async {
    final nowIso = _nowUtcIso();
    final slotStr = switch (slot) {
      ShiftSlot.fullDay => 'full_day',
      ShiftSlot.morning => 'morning',
      ShiftSlot.afternoon => 'afternoon',
    };

    await db.transaction(() async {
      final activeOnDate = await (db.select(db.siteAssignments)
            ..where((t) =>
                t.contractorId.equals(contractorId) &
                t.workerId.equals(workerId) &
                t.assignmentDate.equals(dateIso) &
                t.isActive.equals(true)))
          .get();

      final existingSlots = activeOnDate.map((a) {
        return switch (a.shiftSlot) {
          'morning' => ShiftSlot.morning,
          'afternoon' => ShiftSlot.afternoon,
          _ => ShiftSlot.fullDay,
        };
      }).toList();

      SplitShiftCalculator.validateAssignment(
        existingActiveSlots: existingSlots,
        newSlot: slot,
      );

      final plannedBp = SplitShiftCalculator.plannedFractionBpForSlot(slot);

      await db.into(db.siteAssignments).insert(
            SiteAssignmentsCompanion.insert(
              id: id,
              contractorId: contractorId,
              workSiteId: workSiteId,
              workerId: workerId,
              assignmentDate: dateIso,
              shiftSlot: slotStr,
              plannedFractionBp: plannedBp,
              createdAt: nowIso,
              updatedAt: nowIso,
              syncStatus: const Value('pending'),
            ),
          );

      await _enqueueMutation(
        clientMutationId: mutationId,
        targetTable: 'site_assignments',
        entityId: id,
        operation: 'upsert',
        payload: {
          'id': id,
          'contractor_id': contractorId,
          'work_site_id': workSiteId,
          'worker_id': workerId,
          'assignment_date': dateIso,
          'shift_slot': slotStr,
          'planned_fraction': plannedBp / 100.0,
          'is_active': true,
          'version': 1,
          'updated_at': nowIso,
        },
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Attendance (Site-Wise + Central Register Reconciliation)
  // ---------------------------------------------------------------------------

  Stream<List<AttendanceRecord>> watchAttendanceForDate({
    required String contractorId,
    required String dateIso,
  }) {
    return (db.select(db.attendanceRecords)
          ..where((t) =>
              t.contractorId.equals(contractorId) &
              t.workDate.equals(dateIso)))
        .watch();
  }

  Future<void> saveWorkerSiteAttendance({
    required String contractorId,
    required String workSiteId,
    required String workerId,
    required String dateIso,
    required ShiftSlot slot,
    required AttendanceStatus status,
    required String recordId,
    required String allocationId,
    required String mutationId,
    HalfDayConfig halfDayConfig = const HalfDayConfig(),
  }) async {
    final nowIso = _nowUtcIso();
    final slotStr = switch (slot) {
      ShiftSlot.fullDay => 'full_day',
      ShiftSlot.morning => 'morning',
      ShiftSlot.afternoon => 'afternoon',
    };
    final statusStr = switch (status) {
      AttendanceStatus.present => 'present',
      AttendanceStatus.halfDay => 'half_day',
      AttendanceStatus.oneAndHalfDay => 'one_and_half',
      AttendanceStatus.absent => 'absent',
    };

    await db.transaction(() async {
      final worker = await getWorkerById(workerId);
      if (worker == null) {
        throw StateError('Worker not found');
      }
      final site = await (db.select(db.workSites)
            ..where((t) => t.id.equals(workSiteId)))
          .getSingle();

      final resolvedRate = WageCalculator.resolveRate(
        workerDefaultCustomerRatePaise: worker.customerRatePaise,
        workerDefaultWorkerRatePaise: worker.workerRatePaise,
        workSiteCustomerRateOverridePaise: site.overrideCustomerRatePaise,
      );

      final effectiveStatus =
          (slot != ShiftSlot.fullDay && status == AttendanceStatus.present)
              ? AttendanceStatus.halfDay
              : status;

      final allocCalc = WageCalculator.calculate(
        rate: resolvedRate,
        status: effectiveStatus,
        halfDayConfig: halfDayConfig,
      );

      final existingHeader = await (db.select(db.attendanceRecords)
            ..where((t) =>
                t.contractorId.equals(contractorId) &
                t.workerId.equals(workerId) &
                t.workDate.equals(dateIso)))
          .getSingleOrNull();

      final headerId = existingHeader?.id ?? recordId;

      if (existingHeader == null) {
        await db.into(db.attendanceRecords).insert(
              AttendanceRecordsCompanion.insert(
                id: headerId,
                contractorId: contractorId,
                workerId: workerId,
                workDate: dateIso,
                dayStatus: statusStr,
                totalFractionBp: allocCalc.workFractionBp,
                totalCustomerChargePaise: Value(allocCalc.customerChargePaise),
                totalWorkerEarningPaise: Value(allocCalc.workerEarningPaise),
                totalCommissionPaise: Value(allocCalc.commissionPaise),
                createdAt: nowIso,
                updatedAt: nowIso,
                syncStatus: const Value('pending'),
              ),
            );
      }

      // Replace active allocation for this (worker, date, shift_slot)
      final existingAlloc = await (db.select(db.attendanceAllocations)
            ..where((t) =>
                t.contractorId.equals(contractorId) &
                t.workerId.equals(workerId) &
                t.workDate.equals(dateIso) &
                t.shiftSlot.equals(slotStr) &
                t.isActive.equals(true)))
          .getSingleOrNull();

      final targetAllocId = existingAlloc?.id ?? allocationId;
      await db.into(db.attendanceAllocations).insertOnConflictUpdate(
            AttendanceAllocationsCompanion.insert(
              id: targetAllocId,
              contractorId: contractorId,
              attendanceRecordId: headerId,
              workSiteId: workSiteId,
              workerId: workerId,
              workDate: dateIso,
              shiftSlot: slotStr,
              status: statusStr,
              workFractionBp: allocCalc.workFractionBp,
              customerRatePaise: resolvedRate.customerRatePaise,
              workerRatePaise: resolvedRate.workerRatePaise,
              commissionRatePaise: resolvedRate.commissionRatePaise,
              halfDayMethodSnapshot: halfDayConfig.snapshotLabel,
              customerChargePaise: allocCalc.customerChargePaise,
              workerEarningPaise: allocCalc.workerEarningPaise,
              commissionPaise: allocCalc.commissionPaise,
              createdAt: existingAlloc?.createdAt ?? nowIso,
              updatedAt: nowIso,
              syncStatus: const Value('pending'),
            ),
          );

      // Recompute header totals from all active allocations for this day
      final allAllocations = await (db.select(db.attendanceAllocations)
            ..where((t) =>
                t.attendanceRecordId.equals(headerId) &
                t.isActive.equals(true)))
          .get();

      final totalBp =
          allAllocations.fold<int>(0, (s, a) => s + a.workFractionBp);
      final totalCust =
          allAllocations.fold<int>(0, (s, a) => s + a.customerChargePaise);
      final totalWorker =
          allAllocations.fold<int>(0, (s, a) => s + a.workerEarningPaise);
      final totalComm = totalCust - totalWorker;
      final headerStatus = totalBp >= 150
          ? 'one_and_half'
          : totalBp >= 100
              ? 'present'
              : totalBp >= 50
                  ? 'half_day'
                  : 'absent';

      await (db.update(db.attendanceRecords)..where((t) => t.id.equals(headerId)))
          .write(
        AttendanceRecordsCompanion(
          dayStatus: Value(headerStatus),
          totalFractionBp: Value(totalBp),
          totalCustomerChargePaise: Value(totalCust),
          totalWorkerEarningPaise: Value(totalWorker),
          totalCommissionPaise: Value(totalComm),
          updatedAt: Value(nowIso),
          syncStatus: const Value('pending'),
        ),
      );

      await _enqueueMutation(
        clientMutationId: '${mutationId}_hdr',
        targetTable: 'attendance_records',
        entityId: headerId,
        operation: 'upsert',
        payload: {
          'id': headerId,
          'contractor_id': contractorId,
          'worker_id': workerId,
          'work_date': dateIso,
          'day_status': headerStatus,
          'total_fraction': totalBp / 100.0,
          'total_customer_charge_paise': totalCust,
          'total_worker_earning_paise': totalWorker,
          'total_commission_paise': totalComm,
          'updated_at': nowIso,
        },
      );

      await _enqueueMutation(
        clientMutationId: '${mutationId}_alloc',
        targetTable: 'attendance_allocations',
        entityId: targetAllocId,
        operation: 'upsert',
        payload: {
          'id': targetAllocId,
          'contractor_id': contractorId,
          'attendance_record_id': headerId,
          'work_site_id': workSiteId,
          'worker_id': workerId,
          'work_date': dateIso,
          'shift_slot': slotStr,
          'status': statusStr,
          'work_fraction': allocCalc.workFractionBp / 100.0,
          'customer_rate_paise': resolvedRate.customerRatePaise,
          'worker_rate_paise': resolvedRate.workerRatePaise,
          'commission_rate_paise': resolvedRate.commissionRatePaise,
          'half_day_method_snapshot': halfDayConfig.snapshotLabel,
          'customer_charge_paise': allocCalc.customerChargePaise,
          'worker_earning_paise': allocCalc.workerEarningPaise,
          'commission_paise': allocCalc.commissionPaise,
          'updated_at': nowIso,
        },
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Advances & Payments
  // ---------------------------------------------------------------------------

  Stream<List<WorkerAdvance>> watchAdvances(String contractorId) {
    return (db.select(db.workerAdvances)
          ..where((t) => t.contractorId.equals(contractorId))
          ..orderBy([(t) => OrderingTerm.desc(t.advanceDate)]))
        .watch();
  }

  Future<void> recordAdvance({
    required String id,
    required String clientRequestId,
    required String contractorId,
    required String workerId,
    required int amountPaise,
    required String dateIso,
    required PaymentMethod method,
    String? note,
  }) async {
    if (amountPaise <= 0) {
      throw ArgumentError('Advance amount must be greater than 0.');
    }
    final nowIso = _nowUtcIso();
    final methodStr = switch (method) {
      PaymentMethod.cash => 'cash',
      PaymentMethod.upi => 'upi',
      PaymentMethod.other => 'other',
    };

    await db.transaction(() async {
      await db.into(db.workerAdvances).insert(
            WorkerAdvancesCompanion.insert(
              id: id,
              contractorId: contractorId,
              workerId: workerId,
              clientRequestId: clientRequestId,
              amountPaise: amountPaise,
              advanceDate: dateIso,
              paymentMethod: methodStr,
              note: Value(note?.trim().isEmpty == true ? null : note?.trim()),
              createdAt: nowIso,
              updatedAt: nowIso,
              syncStatus: const Value('pending'),
            ),
          );

      await _enqueueMutation(
        clientMutationId: clientRequestId,
        targetTable: 'worker_advances',
        entityId: id,
        operation: 'insert',
        payload: {
          'id': id,
          'contractor_id': contractorId,
          'worker_id': workerId,
          'client_request_id': clientRequestId,
          'amount_paise': amountPaise,
          'advance_date': dateIso,
          'payment_method': methodStr,
          'note': note?.trim().isEmpty == true ? null : note?.trim(),
          'created_at': nowIso,
          'updated_at': nowIso,
        },
      );
    });
  }

  Future<void> removeSiteAssignment({
    required String assignmentId,
    required String contractorId,
    required String mutationId,
  }) async {
    final existing = await (db.select(db.siteAssignments)
          ..where((t) => t.id.equals(assignmentId)))
        .getSingleOrNull();
    if (existing == null) return;
    final nowIso = _nowUtcIso();
    final newVersion = existing.version + 1;

    await db.transaction(() async {
      await (db.update(db.siteAssignments)
            ..where((t) => t.id.equals(assignmentId)))
          .write(
        SiteAssignmentsCompanion(
          isActive: const Value(false),
          version: Value(newVersion),
          updatedAt: Value(nowIso),
          syncStatus: const Value('pending'),
        ),
      );
      await _enqueueMutation(
        clientMutationId: mutationId,
        targetTable: 'site_assignments',
        entityId: assignmentId,
        operation: 'upsert',
        payload: {
          'id': existing.id,
          'contractor_id': contractorId,
          'work_site_id': existing.workSiteId,
          'worker_id': existing.workerId,
          'assignment_date': existing.assignmentDate,
          'shift_slot': existing.shiftSlot,
          'planned_fraction': existing.plannedFractionBp / 100.0,
          'is_active': false,
          'version': newVersion,
          'updated_at': nowIso,
        },
      );
    });
  }

  Future<void> updateWorkSiteStatus({
    required String siteId,
    required String contractorId,
    required String newStatus,
    required String mutationId,
  }) async {
    final existing = await (db.select(db.workSites)
          ..where((t) => t.id.equals(siteId)))
        .getSingleOrNull();
    if (existing == null) return;
    final nowIso = _nowUtcIso();
    final newVersion = existing.version + 1;

    await db.transaction(() async {
      await (db.update(db.workSites)..where((t) => t.id.equals(siteId))).write(
        WorkSitesCompanion(
          status: Value(newStatus),
          version: Value(newVersion),
          updatedAt: Value(nowIso),
          syncStatus: const Value('pending'),
        ),
      );
      await _enqueueMutation(
        clientMutationId: mutationId,
        targetTable: 'work_sites',
        entityId: siteId,
        operation: 'upsert',
        payload: {
          'id': existing.id,
          'contractor_id': contractorId,
          'customer_id': existing.customerId,
          'site_name': existing.siteName,
          'address': existing.address,
          'start_date': existing.startDate,
          'end_date': existing.endDate,
          'status': newStatus,
          'override_customer_rate_paise': existing.overrideCustomerRatePaise,
          'version': newVersion,
          'updated_at': nowIso,
        },
      );
    });
  }

  Stream<List<SiteOwnerPayment>> watchSiteOwnerPayments({
    required String contractorId,
    required String workSiteId,
  }) {
    return (db.select(db.siteOwnerPayments)
          ..where((t) =>
              t.contractorId.equals(contractorId) &
              t.workSiteId.equals(workSiteId))
          ..orderBy([(t) => OrderingTerm.desc(t.paymentDate)]))
        .watch();
  }

  Stream<int> watchSiteTotalCustomerCharge({
    required String contractorId,
    required String workSiteId,
  }) {
    final query = db.select(db.attendanceAllocations)
      ..where((t) =>
          t.contractorId.equals(contractorId) &
          t.workSiteId.equals(workSiteId) &
          t.isActive.equals(true));
    return query.watch().map(
          (rows) => rows.fold<int>(0, (s, a) => s + a.customerChargePaise),
        );
  }

  Future<void> recordSiteOwnerPayment({
    required String id,
    required String clientRequestId,
    required String contractorId,
    required String workSiteId,
    required int amountPaise,
    required String dateIso,
    required PaymentMethod method,
    String? note,
  }) async {
    if (amountPaise <= 0) {
      throw ArgumentError('Payment amount must be greater than 0.');
    }
    final nowIso = _nowUtcIso();
    final methodStr = switch (method) {
      PaymentMethod.cash => 'cash',
      PaymentMethod.upi => 'upi',
      PaymentMethod.other => 'other',
    };

    await db.transaction(() async {
      await db.into(db.siteOwnerPayments).insert(
            SiteOwnerPaymentsCompanion.insert(
              id: id,
              contractorId: contractorId,
              workSiteId: workSiteId,
              clientRequestId: clientRequestId,
              amountPaise: amountPaise,
              paymentDate: dateIso,
              paymentMethod: methodStr,
              note: Value(note?.trim().isEmpty == true ? null : note?.trim()),
              createdAt: nowIso,
              updatedAt: nowIso,
              syncStatus: const Value('pending'),
            ),
          );

      await _enqueueMutation(
        clientMutationId: clientRequestId,
        targetTable: 'site_owner_payments',
        entityId: id,
        operation: 'insert',
        payload: {
          'id': id,
          'contractor_id': contractorId,
          'work_site_id': workSiteId,
          'client_request_id': clientRequestId,
          'amount_paise': amountPaise,
          'payment_date': dateIso,
          'payment_method': methodStr,
          'note': note?.trim().isEmpty == true ? null : note?.trim(),
          'created_at': nowIso,
          'updated_at': nowIso,
        },
      );
    });
  }

  Stream<List<WorkerPayment>> watchPayments(String contractorId) {
    return (db.select(db.workerPayments)
          ..where((t) => t.contractorId.equals(contractorId))
          ..orderBy([(t) => OrderingTerm.desc(t.paymentDate)]))
        .watch();
  }

  Stream<List<AttendanceAllocation>> watchAllocationsForDate({
    required String contractorId,
    required String dateIso,
  }) {
    return (db.select(db.attendanceAllocations)
          ..where((t) =>
              t.contractorId.equals(contractorId) &
              t.workDate.equals(dateIso) &
              t.isActive.equals(true)))
        .watch();
  }

  Stream<List<SiteAssignment>> watchAssignmentsForDate({
    required String contractorId,
    required String dateIso,
  }) {
    return (db.select(db.siteAssignments)
          ..where((t) =>
              t.contractorId.equals(contractorId) &
              t.assignmentDate.equals(dateIso) &
              t.isActive.equals(true)))
        .watch();
  }

  Stream<List<AttendanceRecord>> watchWorkerAttendance(
    String contractorId,
    String workerId,
  ) {
    return (db.select(db.attendanceRecords)
          ..where((t) =>
              t.contractorId.equals(contractorId) &
              t.workerId.equals(workerId))
          ..orderBy([(t) => OrderingTerm.desc(t.workDate)]))
        .watch();
  }

  Future<void> recordSettlementPayment({
    required String paymentId,
    required String clientRequestId,
    required String contractorId,
    required String workerId,
    required int amountPaise,
    required int netPayablePaise,
    required String paymentDateIso,
    required PaymentMethod method,
    required String receiptNumber,
    String? note,
  }) async {
    SettlementCalculator.validatePaymentAmount(
      amountPaise: amountPaise,
      netPayablePaise: netPayablePaise,
    );
    final nowIso = _nowUtcIso();
    final methodStr = switch (method) {
      PaymentMethod.cash => 'cash',
      PaymentMethod.upi => 'upi',
      PaymentMethod.other => 'other',
    };

    await db.transaction(() async {
      await db.into(db.workerPayments).insert(
            WorkerPaymentsCompanion.insert(
              id: paymentId,
              contractorId: contractorId,
              workerId: workerId,
              clientRequestId: clientRequestId,
              receiptNumber: receiptNumber,
              amountPaise: amountPaise,
              paymentDate: paymentDateIso,
              paymentMethod: methodStr,
              note: Value(note?.trim().isEmpty == true ? null : note?.trim()),
              createdAt: nowIso,
              updatedAt: nowIso,
              syncStatus: const Value('pending'),
            ),
          );

      await _enqueueMutation(
        clientMutationId: clientRequestId,
        targetTable: 'worker_payments',
        entityId: paymentId,
        operation: 'insert',
        payload: {
          'id': paymentId,
          'contractor_id': contractorId,
          'worker_id': workerId,
          'client_request_id': clientRequestId,
          'receipt_number': receiptNumber,
          'amount_paise': amountPaise,
          'payment_date': paymentDateIso,
          'payment_method': methodStr,
          'note': note?.trim().isEmpty == true ? null : note?.trim(),
          'created_at': nowIso,
          'updated_at': nowIso,
        },
      );
    });
  }

  Future<CommissionSummary> getCommissionSummary({
    required String contractorId,
    required String startDateIso,
    required String endDateIso,
  }) async {
    final rows = await (db.select(db.attendanceAllocations)
          ..where((t) =>
              t.contractorId.equals(contractorId) &
              t.isActive.equals(true) &
              t.workDate.isBiggerOrEqualValue(startDateIso) &
              t.workDate.isSmallerOrEqualValue(endDateIso)))
        .get();

    final entries = rows.map(
      (r) => CommissionEntry(
        workDateIso: r.workDate,
        workSiteId: r.workSiteId,
        workerId: r.workerId,
        status: switch (r.status) {
          'present' => AttendanceStatus.present,
          'half_day' => AttendanceStatus.halfDay,
          'one_and_half' => AttendanceStatus.oneAndHalfDay,
          _ => AttendanceStatus.absent,
        },
        customerChargePaise: r.customerChargePaise,
        workerEarningPaise: r.workerEarningPaise,
      ),
    );
    return CommissionCalculator.summarize(entries);
  }

  Future<SettlementCalculation> computeWorkerWeeklySettlement({
    required String contractorId,
    required String workerId,
    required String weekStartIso,
    required String weekEndIso,
  }) async {
    final records = await (db.select(db.attendanceRecords)
          ..where((t) =>
              t.contractorId.equals(contractorId) &
              t.workerId.equals(workerId) &
              t.workDate.isBiggerOrEqualValue(weekStartIso) &
              t.workDate.isSmallerOrEqualValue(weekEndIso)))
        .get();

    final advances = await (db.select(db.workerAdvances)
          ..where((t) =>
              t.contractorId.equals(contractorId) &
              t.workerId.equals(workerId) &
              t.advanceDate.isSmallerOrEqualValue(weekEndIso)))
        .get();

    final appliedAdvances = await (db.select(db.paymentAllocations)
          ..where((t) =>
              t.contractorId.equals(contractorId) &
              t.allocationType.equals('advance_deduction')))
        .get();

    final payments = await (db.select(db.workerPayments)
          ..where((t) =>
              t.contractorId.equals(contractorId) &
              t.workerId.equals(workerId) &
              t.paymentDate.isBiggerOrEqualValue(weekStartIso) &
              t.paymentDate.isSmallerOrEqualValue(weekEndIso)))
        .get();

    final totalAdv = advances.fold<int>(0, (s, a) => s + a.amountPaise);
    final totalApplied = appliedAdvances.fold<int>(0, (s, a) => s + a.amountPaise);
    final unapplied = (totalAdv - totalApplied).clamp(0, totalAdv);
    final prevPaid = payments.fold<int>(0, (s, p) => s + p.amountPaise);

    return SettlementCalculator.calculate(
      dailyRecords: records
          .map(
            (r) => DayAttendanceEntry(
              workDateIso: r.workDate,
              dayStatus: switch (r.dayStatus) {
                'present' => AttendanceStatus.present,
                'half_day' => AttendanceStatus.halfDay,
                'one_and_half' => AttendanceStatus.oneAndHalfDay,
                _ => AttendanceStatus.absent,
              },
              workerEarningPaise: r.totalWorkerEarningPaise,
            ),
          )
          .toList(),
      unappliedAdvancesPaise: unapplied,
      previousPaymentsPaise: prevPaid,
    );
  }
}
