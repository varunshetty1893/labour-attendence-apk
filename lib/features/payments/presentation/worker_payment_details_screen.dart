import 'package:flutter/material.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/utils/form_validators.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';

/// Screen 21 — Worker Payment Details & Settle Payment form.
class WorkerPaymentDetailsScreen extends StatefulWidget {
  const WorkerPaymentDetailsScreen({super.key, required this.workerId});

  final String workerId;

  @override
  State<WorkerPaymentDetailsScreen> createState() =>
      _WorkerPaymentDetailsScreenState();
}

class _WorkerPaymentDetailsScreenState
    extends State<WorkerPaymentDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  PaymentMethod _method = PaymentMethod.cash;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _settle() {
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
      appBar: AppBar(title: Text(l10n.workerPaymentDetails)),
      body: SafeArea(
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
                        _RowItem(l10n.fullDaysLabel, '0'),
                        _RowItem(l10n.halfDaysLabel, '0'),
                        _RowItem(l10n.absentDaysLabel, '0'),
                        const Divider(height: 20),
                        _RowItem(l10n.totalEarnings, MoneyUtils.formatPaise(0)),
                        _RowItem(l10n.totalAdvances, MoneyUtils.formatPaise(0)),
                        _RowItem(
                          l10n.previousPaymentsLabel,
                          MoneyUtils.formatPaise(0),
                        ),
                        const Divider(height: 20),
                        _RowItem(
                          l10n.amountPayable,
                          MoneyUtils.formatPaise(0),
                          bold: true,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: FormValidators.requiredLabel(l10n.amountPaid),
                    prefixText: '₹ ',
                  ),
                  validator: (v) => FormValidators.positiveRupees(
                    v,
                    errRequired: l10n.errRequired,
                    errPositive: l10n.errAmountPositive,
                  ),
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
                  onSelectionChanged: (s) => setState(() => _method = s.first),
                ),
                const SizedBox(height: 22),
                BigButton(
                  label: l10n.settlePayment,
                  icon: Icons.check_circle_outline_rounded,
                  onPressed: _settle,
                ),
              ],
            ),
          ),
        ),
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
