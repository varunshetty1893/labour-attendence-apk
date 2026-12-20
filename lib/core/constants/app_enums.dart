enum WorkerType { painter, helper }

enum AttendanceStatus { present, halfDay, oneAndHalfDay, absent }

enum ShiftSlot { fullDay, morning, afternoon }

enum PaymentMethod { cash, upi, other }

enum PaymentStatus { pending, partiallyPaid, paid }

enum SiteStatus { active, completed }

enum HalfDayMethod { percent, fixedAmount }

enum SyncState {
  onlineSynced,
  offline,
  syncing,
  pendingChanges,
  syncError,
  conflictNeedsReview,
}
