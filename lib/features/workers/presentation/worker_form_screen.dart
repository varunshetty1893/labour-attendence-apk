import 'package:flutter/material.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/form_validators.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';

/// Screens 07 & 08 — Add Worker / Edit Worker Form (wired to Drift repository).
class WorkerFormScreen extends ConsumerStatefulWidget {
  const WorkerFormScreen({super.key, this.workerId});

  final String? workerId;

  bool get isEditing => workerId != null;

  @override
  ConsumerState<WorkerFormScreen> createState() => _WorkerFormScreenState();
}

class _WorkerFormScreenState extends ConsumerState<WorkerFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _customerRateController = TextEditingController();
  final _workerRateController = TextEditingController();
  WorkerType _workerType = WorkerType.painter;
  bool _isActive = true;
  bool _isSaving = false;
  bool _loadedExisting = false;

  int get _commissionPaise {
    final customer =
        MoneyUtils.parseRupeesToPaise(_customerRateController.text) ?? 0;
    final worker =
        MoneyUtils.parseRupeesToPaise(_workerRateController.text) ?? 0;
    return customer - worker;
  }

  @override
  void initState() {
    super.initState();
    if (widget.isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadWorker());
    }
  }

  Future<void> _loadWorker() async {
    if (_loadedExisting || widget.workerId == null) return;
    final repo = ref.read(paintTrackRepositoryProvider);
    final w = await repo.getWorkerById(widget.workerId!);
    if (w == null || !mounted) return;
    setState(() {
      _loadedExisting = true;
      _nameController.text = w.fullName;
      _phoneController.text = w.phone ?? '';
      _customerRateController.text = (w.customerRatePaise / 100).toStringAsFixed(0);
      _workerRateController.text = (w.workerRatePaise / 100).toStringAsFixed(0);
      _workerType =
          w.workerType == 'helper' ? WorkerType.helper : WorkerType.painter;
      _isActive = w.isActive;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _customerRateController.dispose();
    _workerRateController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false) || _isSaving) return;
    if (_commissionPaise < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.errRateCommission)),
      );
      return;
    }

    setState(() => _isSaving = true);
    const uuid = Uuid();
    final repo = ref.read(paintTrackRepositoryProvider);
    final contractorId = ref.read(activeContractorIdProvider);

    try {
      await repo.saveWorker(
        id: widget.workerId ?? uuid.v4(),
        contractorId: contractorId,
        fullName: _nameController.text,
        phone: _phoneController.text,
        workerType: _workerType,
        customerRatePaise:
            MoneyUtils.parseRupeesToPaise(_customerRateController.text)!,
        workerRatePaise:
            MoneyUtils.parseRupeesToPaise(_workerRateController.text)!,
        isActive: _isActive,
        isNew: !widget.isEditing,
        mutationId: uuid.v4(),
        rateHistoryId: uuid.v4(),
        auditId: uuid.v4(),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.savedLocally)),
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
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: FormValidators.requiredLabel(l10n.workerName),
                  ),
                  validator: (v) => FormValidators.requiredText(
                    v,
                    errRequired: l10n.errRequired,
                    minLength: 2,
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(labelText: l10n.phoneLabel),
                  validator: (v) => FormValidators.optionalPhone(
                    v,
                    errInvalidPhone: l10n.errInvalidPhone,
                  ),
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
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: FormValidators.requiredLabel(l10n.customerRate),
                    prefixText: '₹ ',
                  ),
                  onChanged: (_) => setState(() {}),
                  validator: (v) => FormValidators.nonNegativeRupees(
                    v,
                    errRequired: l10n.errRequired,
                    errInvalidNumber: l10n.errInvalidNumber,
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _workerRateController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: FormValidators.requiredLabel(l10n.workerRate),
                    prefixText: '₹ ',
                  ),
                  onChanged: (_) => setState(() {}),
                  validator: (v) {
                    final baseErr = FormValidators.nonNegativeRupees(
                      v,
                      errRequired: l10n.errRequired,
                      errInvalidNumber: l10n.errInvalidNumber,
                    );
                    if (baseErr != null) return baseErr;
                    if (_commissionPaise < 0) return l10n.errRateCommission;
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
                  isLoading: _isSaving,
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
