import 'package:drift/drift.dart';
import 'sync_columns.dart';

// ============================================================================
// 13 Mirrored Supabase Tables (all money in integer paise, dates YYYY-MM-DD,
// fractions stored in basis points: 0, 50, 100 to avoid float rounding bugs).
// ============================================================================

class Profiles extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get ownerName => text().withDefault(const Constant(''))();
  TextColumn get businessName => text().withDefault(const Constant('PaintTrack'))();
  TextColumn get phone => text().nullable()();
  TextColumn get languageCode => text().withDefault(const Constant('en'))();
  TextColumn get currencyCode => text().withDefault(const Constant('INR'))();
  TextColumn get halfDayMethod => text().withDefault(const Constant('percent'))();
  IntColumn get halfDayPercent => integer().withDefault(const Constant(50))();
  IntColumn get halfDayFixedPaise => integer().nullable()();
  IntColumn get roundingUnitPaise => integer().withDefault(const Constant(100))();
  IntColumn get settlementDay => integer().withDefault(const Constant(7))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class Workers extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get workerCode => text()();
  TextColumn get fullName => text()();
  TextColumn get phone => text().nullable()();
  TextColumn get workerType => text()(); // painter | helper
  IntColumn get customerRatePaise => integer()();
  IntColumn get workerRatePaise => integer()();
  IntColumn get commissionRatePaise => integer()();
  TextColumn get joinedDate => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class WorkerRateHistories extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get workerId => text().references(Workers, #id)();
  IntColumn get customerRatePaise => integer()();
  IntColumn get workerRatePaise => integer()();
  IntColumn get commissionRatePaise => integer()();
  TextColumn get effectiveFrom => text()();
  TextColumn get reason => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class Customers extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get fullName => text()();
  TextColumn get phone => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class WorkSites extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get customerId => text().references(Customers, #id)();
  TextColumn get siteName => text()();
  TextColumn get address => text().nullable()();
  TextColumn get startDate => text()();
  TextColumn get endDate => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  IntColumn get overrideCustomerRatePaise => integer().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class SiteAssignments extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get workSiteId => text().references(WorkSites, #id)();
  TextColumn get workerId => text().references(Workers, #id)();
  TextColumn get assignmentDate => text()();
  TextColumn get shiftSlot => text()(); // full_day | morning | afternoon
  IntColumn get plannedFractionBp => integer()(); // 50 or 100
  IntColumn get overrideCustomerRatePaise => integer().nullable()();
  IntColumn get overrideWorkerRatePaise => integer().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class AttendanceRecords extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get workerId => text().references(Workers, #id)();
  TextColumn get workDate => text()();
  TextColumn get dayStatus => text()(); // present | half_day | absent
  IntColumn get totalFractionBp => integer()(); // 0, 50, 100
  IntColumn get totalCustomerChargePaise => integer().withDefault(const Constant(0))();
  IntColumn get totalWorkerEarningPaise => integer().withDefault(const Constant(0))();
  IntColumn get totalCommissionPaise => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  BoolColumn get isLockedBySettlement => boolean().withDefault(const Constant(false))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class AttendanceAllocations extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get attendanceRecordId => text().references(AttendanceRecords, #id)();
  TextColumn get workSiteId => text().references(WorkSites, #id)();
  TextColumn get siteAssignmentId => text().nullable().references(SiteAssignments, #id)();
  TextColumn get workerId => text().references(Workers, #id)();
  TextColumn get workDate => text()();
  TextColumn get shiftSlot => text()(); // full_day | morning | afternoon
  TextColumn get status => text()(); // present | half_day | absent
  IntColumn get workFractionBp => integer()(); // 0, 50, 100
  IntColumn get customerRatePaise => integer()();
  IntColumn get workerRatePaise => integer()();
  IntColumn get commissionRatePaise => integer()();
  TextColumn get halfDayMethodSnapshot => text()();
  IntColumn get customerChargePaise => integer()();
  IntColumn get workerEarningPaise => integer()();
  IntColumn get commissionPaise => integer()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class WorkerAdvances extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get workerId => text().references(Workers, #id)();
  TextColumn get clientRequestId => text().unique()();
  IntColumn get amountPaise => integer()();
  TextColumn get advanceDate => text()();
  TextColumn get paymentMethod => text()(); // cash | upi | other
  TextColumn get note => text().nullable()();
  BoolColumn get isReversal => boolean().withDefault(const Constant(false))();
  TextColumn get reversesId => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class WeeklySettlements extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get workerId => text().references(Workers, #id)();
  TextColumn get weekStartDate => text()();
  TextColumn get weekEndDate => text()();
  IntColumn get fullDaysCount => integer().withDefault(const Constant(0))();
  IntColumn get halfDaysCount => integer().withDefault(const Constant(0))();
  IntColumn get absentDaysCount => integer().withDefault(const Constant(0))();
  IntColumn get grossEarningsPaise => integer().withDefault(const Constant(0))();
  IntColumn get advancesAppliedPaise => integer().withDefault(const Constant(0))();
  IntColumn get previousPaymentsPaise => integer().withDefault(const Constant(0))();
  IntColumn get paidAmountPaise => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class WorkerPayments extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get workerId => text().references(Workers, #id)();
  TextColumn get settlementId => text().nullable().references(WeeklySettlements, #id)();
  TextColumn get clientRequestId => text().unique()();
  TextColumn get receiptNumber => text()();
  IntColumn get amountPaise => integer()();
  TextColumn get paymentDate => text()();
  TextColumn get paymentMethod => text()(); // cash | upi | other
  TextColumn get note => text().nullable()();
  BoolColumn get isReversal => boolean().withDefault(const Constant(false))();
  TextColumn get reversesId => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class PaymentAllocations extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get settlementId => text().references(WeeklySettlements, #id)();
  TextColumn get paymentId => text().nullable().references(WorkerPayments, #id)();
  TextColumn get advanceId => text().nullable().references(WorkerAdvances, #id)();
  TextColumn get allocationType => text()(); // advance_deduction | payment_applied
  IntColumn get amountPaise => integer()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class AuditLogs extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get action => text()();
  TextColumn get beforeDataJson => text().nullable()();
  TextColumn get afterDataJson => text().nullable()();
  TextColumn get reason => text().nullable()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class SiteOwnerPayments extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get contractorId => text()();
  TextColumn get workSiteId => text().references(WorkSites, #id)();
  TextColumn get clientRequestId => text().unique()();
  IntColumn get amountPaise => integer()();
  TextColumn get paymentDate => text()();
  TextColumn get paymentMethod => text()(); // cash | upi | other
  TextColumn get note => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

// ============================================================================
// 3 Local-Only Tables (NOT pushed to Supabase)
// ============================================================================

class SyncQueueEntries extends Table {
  TextColumn get id => text()();
  TextColumn get clientMutationId => text().unique()();
  TextColumn get targetTable => text()();
  TextColumn get entityId => text()();
  TextColumn get operation => text()(); // upsert | insert
  TextColumn get payloadJson => text()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get nextRetryAt => text().nullable()(); // ISO-8601 UTC
  TextColumn get status => text().withDefault(const Constant('queued'))(); // queued | in_flight | failed | conflict
  TextColumn get lastError => text().nullable()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class SyncMetadataEntries extends Table {
  TextColumn get targetTable => text()();
  TextColumn get lastPulledAt => text().nullable()();
  TextColumn get lastPushSuccessAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {targetTable};
}

class AppPreferences extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}
