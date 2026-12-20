import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 22 — Record Advance & Advance History.
class RecordAdvanceScreen extends StatefulWidget {
  const RecordAdvanceScreen({super.key});

  @override
  State<RecordAdvanceScreen> createState() => _RecordAdvanceScreenState();
}

class _RecordAdvanceScreenState extends State<RecordAdvanceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime _date = DateTime.now();
  PaymentMethod _method = PaymentMethod.cash;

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

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.comingInNextPhase)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.recordAdvance)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _amountController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: l10n.amountLabel,
                      prefixText: '₹ ',
                    ),
                    validator: (v) {
                      final parsed = MoneyUtils.parseRupeesToPaise(v ?? '');
                      if (parsed == null || parsed <= 0) {
                        return l10n.errAmountPositive;
                      }
                      return null;
                    },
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
            EmptyState(
              icon: Icons.history_rounded,
              title: l10n.noDataYet,
              message: l10n.comingInNextPhase,
            ),
          ],
        ),
      ),
    );
  }
}
