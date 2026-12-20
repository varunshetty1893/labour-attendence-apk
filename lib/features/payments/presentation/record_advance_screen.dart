import 'package:flutter/material.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/form_validators.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 22 — Record Advance & Advance History (wired to Drift repository).
class RecordAdvanceScreen extends ConsumerStatefulWidget {
  const RecordAdvanceScreen({super.key});

  @override
  ConsumerState<RecordAdvanceScreen> createState() =>
      _RecordAdvanceScreenState();
}

class _RecordAdvanceScreenState extends ConsumerState<RecordAdvanceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  String? _selectedWorkerId;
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
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false) || _isSaving) return;
    if (_selectedWorkerId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.errRequired)),
      );
      return;
    }

    setState(() => _isSaving = true);
    const uuid = Uuid();
    final repo = ref.read(paintTrackRepositoryProvider);
    final contractorId = ref.read(activeContractorIdProvider);

    try {
      await repo.recordAdvance(
        id: uuid.v4(),
        clientRequestId: uuid.v4(),
        contractorId: contractorId,
        workerId: _selectedWorkerId!,
        amountPaise: MoneyUtils.parseRupeesToPaise(_amountController.text)!,
        dateIso: AppDateUtils.toIsoDate(_date),
        method: _method,
        note: _noteController.text,
      );
      if (!mounted) return;
      _amountController.clear();
      _noteController.clear();
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.savedLocally)),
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
    final workers = ref.watch(workersStreamProvider).valueOrNull ?? const [];
    final advances = ref.watch(advancesStreamProvider).valueOrNull ?? const [];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.recordAdvance)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: _selectedWorkerId,
                    decoration: InputDecoration(
                      labelText: FormValidators.requiredLabel(l10n.navWorkers),
                    ),
                    items: workers
                        .map(
                          (w) => DropdownMenuItem(
                            value: w.id,
                            child: Text(w.fullName),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => setState(() => _selectedWorkerId = v),
                    validator: (v) => v == null ? l10n.errRequired : null,
                  ),
                  const SizedBox(height: 12),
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
                      subtitle: Text(AppDateUtils.formatDisplay(_date)),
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
                    onSelectionChanged: (s) =>
                        setState(() => _method = s.first),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _noteController,
                    decoration: InputDecoration(labelText: l10n.notesLabel),
                  ),
                  const SizedBox(height: 16),
                  BigButton(
                    label: l10n.recordAdvance,
                    icon: Icons.save_rounded,
                    isLoading: _isSaving,
                    onPressed: _save,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.advancesHistory,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            if (advances.isEmpty)
              EmptyState(
                icon: Icons.history_rounded,
                title: l10n.noDataYet,
                message: l10n.recordAdvance,
              )
            else
              ...advances.map(
                (adv) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(MoneyUtils.formatPaise(adv.amountPaise)),
                    subtitle: Text('${adv.advanceDate} · ${adv.paymentMethod.toUpperCase()}'),
                    trailing: adv.note != null ? Text(adv.note!) : null,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
