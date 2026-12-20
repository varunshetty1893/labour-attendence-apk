import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/form_validators.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/widgets/summary_card.dart';

/// Screen 14 — Work-Site Details (includes Owner Payment / Advance Received log).
class WorkSiteDetailsScreen extends ConsumerWidget {
  const WorkSiteDetailsScreen({super.key, required this.siteId});

  final String siteId;

  Future<void> _showRecordOwnerPaymentSheet(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => _RecordOwnerPaymentSheet(siteId: siteId),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final localeCode = Localizations.localeOf(context).languageCode;
    final repo = ref.watch(paintTrackRepositoryProvider);
    final contractorId = ref.watch(activeContractorIdProvider);

    final sites = ref.watch(workSitesStreamProvider).valueOrNull ?? const [];
    final site = sites.where((s) => s.id == siteId).firstOrNull;
    final workers = ref.watch(workersStreamProvider).valueOrNull ?? const [];
    final assignments =
        (ref.watch(assignmentsForSelectedDateProvider).valueOrNull ?? const [])
            .where((a) => a.workSiteId == siteId)
            .toList();
    final allocations =
        (ref.watch(allocationsForSelectedDateProvider).valueOrNull ?? const [])
            .where((a) => a.workSiteId == siteId)
            .toList();

    final siteWages =
        allocations.fold<int>(0, (s, a) => s + a.workerEarningPaise);
    final siteComm =
        allocations.fold<int>(0, (s, a) => s + a.commissionPaise);
    final isActive = site?.status == 'active';

    return Scaffold(
      appBar: AppBar(
        title: Text(site?.siteName ?? l10n.workSiteDetails),
        actions: [
          if (site != null)
            TextButton(
              onPressed: () async {
                const uuid = Uuid();
                await repo.updateWorkSiteStatus(
                  siteId: site.id,
                  contractorId: contractorId,
                  newStatus: isActive ? 'completed' : 'active',
                  mutationId: uuid.v4(),
                );
              },
              child: Text(isActive ? l10n.markCompleted : l10n.markActive),
            ),
        ],
      ),
      body: StreamBuilder<int>(
        stream: repo.watchSiteTotalCustomerCharge(
          contractorId: contractorId,
          workSiteId: siteId,
        ),
        builder: (context, chargeSnap) {
          final totalBilled = chargeSnap.data ?? 0;

          return StreamBuilder<List<SiteOwnerPayment>>(
            stream: repo.watchSiteOwnerPayments(
              contractorId: contractorId,
              workSiteId: siteId,
            ),
            builder: (context, paySnap) {
              final ownerPayments = paySnap.data ?? const [];
              final totalReceived =
                  ownerPayments.fold<int>(0, (s, p) => s + p.amountPaise);
              final balanceFromOwner =
                  (totalBilled - totalReceived).clamp(0, totalBilled);

              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.35,
                    children: [
                      SummaryCard(
                        label: l10n.todaysWages,
                        value: MoneyUtils.formatPaise(siteWages),
                        icon: Icons.account_balance_wallet_rounded,
                      ),
                      SummaryCard(
                        label: l10n.todaysCommission,
                        value: MoneyUtils.formatPaise(siteComm),
                        icon: Icons.trending_up_rounded,
                        accentColor: AppColors.present,
                      ),
                      SummaryCard(
                        label: l10n.ownerTotalBilledLabel,
                        value: MoneyUtils.formatPaise(totalBilled),
                        icon: Icons.receipt_long_rounded,
                        accentColor: AppColors.textPrimary,
                      ),
                      SummaryCard(
                        label: l10n.ownerReceivedLabel,
                        value: MoneyUtils.formatPaise(totalReceived),
                        icon: Icons.payments_rounded,
                        accentColor: AppColors.present,
                        backgroundTint: AppColors.presentLight,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Card(
                    color: balanceFromOwner > 0
                        ? AppColors.halfDayLight
                        : AppColors.presentLight,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.ownerBalanceLabel,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            MoneyUtils.formatPaise(balanceFromOwner),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: balanceFromOwner > 0
                                  ? AppColors.halfDay
                                  : AppColors.present,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  BigButton(
                    label: l10n.recordOwnerPayment,
                    icon: Icons.add_card_rounded,
                    backgroundColor: AppColors.present,
                    onPressed: () => _showRecordOwnerPaymentSheet(context, ref),
                  ),
                  const SizedBox(height: 10),
                  BigButton(
                    label: l10n.markTodaysAttendance,
                    icon: Icons.fact_check_rounded,
                    onPressed: () => context.push('/attendance/site/$siteId'),
                  ),
                  const SizedBox(height: 10),
                  BigButton(
                    label: l10n.assignWorkers,
                    icon: Icons.group_add_rounded,
                    isOutlined: true,
                    onPressed: () => context.push('/work-sites/$siteId/assign'),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    l10n.ownerPaymentsTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  if (ownerPayments.isEmpty)
                    EmptyState(
                      icon: Icons.payments_outlined,
                      title: l10n.noDataYet,
                      message: l10n.recordOwnerPayment,
                    )
                  else
                    ...ownerPayments.map((p) {
                      final dt = AppDateUtils.fromIsoDate(p.paymentDate);
                      final dayName =
                          AppDateUtils.formatDayName(dt, locale: localeCode);
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          minTileHeight: 68,
                          leading: const CircleAvatar(
                            backgroundColor: AppColors.presentLight,
                            child: Icon(
                              Icons.arrow_downward_rounded,
                              color: AppColors.present,
                            ),
                          ),
                          title: Text(
                            '${AppDateUtils.formatDisplay(dt)} · $dayName',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            '${p.paymentMethod.toUpperCase()}${p.note != null ? ' · ${p.note}' : ''}',
                          ),
                          trailing: StatusBadge(
                            label: MoneyUtils.formatPaise(p.amountPaise),
                            color: AppColors.present,
                            backgroundColor: AppColors.presentLight,
                          ),
                        ),
                      );
                    }),
                  if (assignments.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    Text(
                      l10n.assignWorkers,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    ...assignments.map((a) {
                      final w =
                          workers.where((wr) => wr.id == a.workerId).firstOrNull;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(
                            w?.fullName ?? a.workerId,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle:
                              Text(a.shiftSlot.replaceAll('_', ' ').toUpperCase()),
                        ),
                      );
                    }),
                  ],
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _RecordOwnerPaymentSheet extends ConsumerStatefulWidget {
  const _RecordOwnerPaymentSheet({required this.siteId});

  final String siteId;

  @override
  ConsumerState<_RecordOwnerPaymentSheet> createState() =>
      _RecordOwnerPaymentSheetState();
}

class _RecordOwnerPaymentSheetState
    extends ConsumerState<_RecordOwnerPaymentSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime _date = DateTime.now();
  PaymentMethod _method = PaymentMethod.cash;
  bool _isSaving = false;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false) || _isSaving) return;
    setState(() => _isSaving = true);
    const uuid = Uuid();
    final repo = ref.read(paintTrackRepositoryProvider);
    final contractorId = ref.read(activeContractorIdProvider);

    try {
      await repo.recordSiteOwnerPayment(
        id: uuid.v4(),
        clientRequestId: uuid.v4(),
        contractorId: contractorId,
        workSiteId: widget.siteId,
        amountPaise: MoneyUtils.parseRupeesToPaise(_amountController.text)!,
        dateIso: AppDateUtils.toIsoDate(_date),
        method: _method,
        note: _noteController.text,
      );
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.present,
          content: Text(l10n.savedLocally),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeCode = Localizations.localeOf(context).languageCode;
    final dayName = AppDateUtils.formatDayName(_date, locale: localeCode);

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.recordOwnerPayment,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _amountController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: FormValidators.requiredLabel(l10n.amountLabel),
                  prefixText: '₹ ',
                ),
                validator: (v) => FormValidators.positiveRupees(
                  v,
                  errRequired: l10n.errRequired,
                  errPositive: l10n.errAmountPositive,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.calendar_today_rounded),
                  title: Text(l10n.selectDate),
                  subtitle: Text('${AppDateUtils.formatDisplay(_date)} · $dayName'),
                  onTap: _pickDate,
                ),
              ),
              const SizedBox(height: 12),
              SegmentedButton<PaymentMethod>(
                segments: [
                  ButtonSegment(
                    value: PaymentMethod.cash,
                    label: Text(l10n.paymentCash),
                  ),
                  ButtonSegment(
                    value: PaymentMethod.upi,
                    label: Text(l10n.paymentUpi),
                  ),
                  ButtonSegment(
                    value: PaymentMethod.other,
                    label: Text(l10n.paymentOther),
                  ),
                ],
                selected: {_method},
                onSelectionChanged: (s) => setState(() => _method = s.first),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _noteController,
                decoration: InputDecoration(labelText: l10n.notesLabel),
              ),
              const SizedBox(height: 18),
              BigButton(
                label: l10n.actionSave,
                icon: Icons.save_rounded,
                isLoading: _isSaving,
                onPressed: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
