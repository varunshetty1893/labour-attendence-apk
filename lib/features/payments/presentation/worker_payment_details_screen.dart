import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/domain/settlement_calculator.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/form_validators.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';

/// Screen 21 — Worker Payment Details & Settle Payment form (wired to Drift).
class WorkerPaymentDetailsScreen extends ConsumerStatefulWidget {
  const WorkerPaymentDetailsScreen({
    super.key,
    required this.workerId,
    this.startIso,
    this.endIso,
  });

  final String workerId;
  final String? startIso;
  final String? endIso;

  @override
  ConsumerState<WorkerPaymentDetailsScreen> createState() =>
      _WorkerPaymentDetailsScreenState();
}

class _WorkerPaymentDetailsScreenState
    extends ConsumerState<WorkerPaymentDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  PaymentMethod _method = PaymentMethod.cash;
  bool _isSaving = false;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _settle(SettlementCalculation calc) async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false) || _isSaving) return;
    final amountPaise = MoneyUtils.parseRupeesToPaise(_amountController.text)!;
    if (amountPaise > calc.netPayablePaise) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.absent,
          content: Text(l10n.errOverpayment),
        ),
      );
      return;
    }

    setState(() => _isSaving = true);
    const uuid = Uuid();
    final repo = ref.read(paintTrackRepositoryProvider);
    final contractorId = ref.read(activeContractorIdProvider);
    final now = DateTime.now();

    try {
      await repo.recordSettlementPayment(
        paymentId: uuid.v4(),
        clientRequestId: uuid.v4(),
        contractorId: contractorId,
        workerId: widget.workerId,
        amountPaise: amountPaise,
        netPayablePaise: calc.netPayablePaise,
        paymentDateIso: AppDateUtils.toIsoDate(now),
        method: _method,
        receiptNumber: 'PT-${now.millisecondsSinceEpoch % 1000000}',
        note: _noteController.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.present,
          content: Text(l10n.savedLocally),
        ),
      );
      context.pop();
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
    final repo = ref.watch(paintTrackRepositoryProvider);
    final contractorId = ref.watch(activeContractorIdProvider);
    final workers = ref.watch(workersStreamProvider).valueOrNull ?? const [];
    final worker = workers.where((w) => w.id == widget.workerId).firstOrNull;
    final (weekStart, weekEnd) = AppDateUtils.weekRangeForDate(DateTime.now());
    final effectiveStart = widget.startIso ?? AppDateUtils.toIsoDate(weekStart);
    final effectiveEnd = widget.endIso ?? AppDateUtils.toIsoDate(weekEnd);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(worker?.fullName ?? l10n.workerPaymentDetails),
            Text(
              '$effectiveStart — $effectiveEnd',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
      body: FutureBuilder<SettlementCalculation>(
        future: repo.computeWorkerWeeklySettlement(
          contractorId: contractorId,
          workerId: widget.workerId,
          weekStartIso: effectiveStart,
          weekEndIso: effectiveEnd,
        ),
        builder: (context, snapshot) {
          final calc = snapshot.data;
          if (calc == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _RowItem(l10n.fullDaysLabel, '${calc.fullDays}'),
                            _RowItem(l10n.halfDaysLabel, '${calc.halfDays}'),
                            _RowItem(l10n.absentDaysLabel, '${calc.absentDays}'),
                            const Divider(height: 20),
                            _RowItem(
                              l10n.totalEarnings,
                              MoneyUtils.formatPaise(calc.grossEarningsPaise),
                            ),
                            _RowItem(
                              l10n.totalAdvances,
                              MoneyUtils.formatPaise(calc.advanceDeductedPaise),
                            ),
                            _RowItem(
                              l10n.previousPaymentsLabel,
                              MoneyUtils.formatPaise(calc.previousPaymentsPaise),
                            ),
                            const Divider(height: 20),
                            _RowItem(
                              l10n.amountPayable,
                              MoneyUtils.formatPaise(calc.netPayablePaise),
                              bold: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _amountController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: FormValidators.requiredLabel(l10n.amountPaid),
                        prefixText: '₹ ',
                      ),
                      validator: (v) {
                        final base = FormValidators.positiveRupees(
                          v,
                          errRequired: l10n.errRequired,
                          errPositive: l10n.errAmountPositive,
                        );
                        if (base != null) return base;
                        final paise = MoneyUtils.parseRupeesToPaise(v ?? '') ?? 0;
                        if (paise > calc.netPayablePaise) {
                          return l10n.errOverpayment;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.paymentMethod,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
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
                      onSelectionChanged: (s) =>
                          setState(() => _method = s.first),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _noteController,
                      decoration: InputDecoration(labelText: l10n.notesLabel),
                    ),
                    const SizedBox(height: 22),
                    BigButton(
                      label: l10n.settlePayment,
                      icon: Icons.check_circle_outline_rounded,
                      isLoading: _isSaving,
                      onPressed: calc.netPayablePaise > 0
                          ? () => _settle(calc)
                          : null,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RowItem extends StatelessWidget {
  const _RowItem(this.label, this.value, {this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: bold ? 18 : 15,
      fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }
}
