import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';

/// Screens 07 & 08 — Add Worker / Edit Worker Form (shared clean widget).
class WorkerFormScreen extends StatefulWidget {
  const WorkerFormScreen({super.key, this.workerId});

  final String? workerId;

  bool get isEditing => workerId != null;

  @override
  State<WorkerFormScreen> createState() => _WorkerFormScreenState();
}

class _WorkerFormScreenState extends State<WorkerFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _customerRateController = TextEditingController();
  final _workerRateController = TextEditingController();
  WorkerType _workerType = WorkerType.painter;
  bool _isActive = true;

  int get _commissionPaise {
    final customer = MoneyUtils.parseRupeesToPaise(_customerRateController.text) ?? 0;
    final worker = MoneyUtils.parseRupeesToPaise(_workerRateController.text) ?? 0;
    return customer - worker;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _customerRateController.dispose();
    _workerRateController.dispose();
    super.dispose();
  }

  void _save() {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_commissionPaise < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.errRateCommission)),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.comingInNextPhase)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final commission = _commissionPaise;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditing ? l10n.editWorker : l10n.addWorker),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: l10n.workerName),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? l10n.errRequired : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(labelText: l10n.phoneLabel),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.workerType,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                SegmentedButton<WorkerType>(
                  segments: [
                    ButtonSegment(
                      value: WorkerType.painter,
                      label: Text(l10n.workerTypePainter),
                      icon: const Icon(Icons.format_paint_rounded),
                    ),
                    ButtonSegment(
                      value: WorkerType.helper,
                      label: Text(l10n.workerTypeHelper),
                      icon: const Icon(Icons.handyman_rounded),
                    ),
                  ],
                  selected: {_workerType},
                  onSelectionChanged: (set) =>
                      setState(() => _workerType = set.first),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _customerRateController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: l10n.customerRate,
                    prefixText: '₹ ',
                  ),
                  onChanged: (_) => setState(() {}),
                  validator: (v) {
                    final parsed = MoneyUtils.parseRupeesToPaise(v ?? '');
                    if (parsed == null || parsed < 0) return l10n.errRequired;
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _workerRateController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: l10n.workerRate,
                    prefixText: '₹ ',
                  ),
                  onChanged: (_) => setState(() {}),
                  validator: (v) {
                    final parsed = MoneyUtils.parseRupeesToPaise(v ?? '');
                    if (parsed == null || parsed < 0) return l10n.errRequired;
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                Card(
                  color: commission < 0
                      ? AppColors.absentLight
                      : AppColors.presentLight,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.commission,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          MoneyUtils.formatPaise(commission),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: commission < 0
                                ? AppColors.absent
                                : AppColors.present,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (widget.isEditing) ...[
                  const SizedBox(height: 14),
                  SwitchListTile(
                    title: Text(_isActive ? l10n.active : l10n.inactive),
                    value: _isActive,
                    onChanged: (v) => setState(() => _isActive = v),
                  ),
                ],
                const SizedBox(height: 22),
                BigButton(
                  label: l10n.actionSave,
                  icon: Icons.save_rounded,
                  onPressed: _save,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
