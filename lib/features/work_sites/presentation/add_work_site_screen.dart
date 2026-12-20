import 'package:flutter/material.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/form_validators.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';

/// Screen 13 — Add Work Site (wired to Drift repository).
class AddWorkSiteScreen extends ConsumerStatefulWidget {
  const AddWorkSiteScreen({super.key});

  @override
  ConsumerState<AddWorkSiteScreen> createState() => _AddWorkSiteScreenState();
}

class _AddWorkSiteScreenState extends ConsumerState<AddWorkSiteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _siteNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _rateOverrideController = TextEditingController();
  String? _selectedCustomerId;
  DateTime _startDate = DateTime.now();
  DateTime? _endDate;
  bool _isSaving = false;

  @override
  void dispose() {
    _siteNameController.dispose();
    _addressController.dispose();
    _rateOverrideController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isStart}) async {
    final initial = isStart ? _startDate : (_endDate ?? _startDate);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() {
      if (isStart) {
        _startDate = picked;
      } else {
        _endDate = picked;
      }
    });
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false) || _isSaving) return;
    if (_selectedCustomerId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.errRequired)),
      );
      return;
    }
    if (_endDate != null && _endDate!.isBefore(_startDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.errEndDateBeforeStart)),
      );
      return;
    }

    setState(() => _isSaving = true);
    const uuid = Uuid();
    final repo = ref.read(paintTrackRepositoryProvider);
    final contractorId = ref.read(activeContractorIdProvider);

    try {
      await repo.saveWorkSite(
        id: uuid.v4(),
        contractorId: contractorId,
        customerId: _selectedCustomerId!,
        siteName: _siteNameController.text,
        address: _addressController.text,
        startDateIso: AppDateUtils.toIsoDate(_startDate),
        endDateIso: _endDate != null ? AppDateUtils.toIsoDate(_endDate!) : null,
        overrideCustomerRatePaise:
            MoneyUtils.parseRupeesToPaise(_rateOverrideController.text),
        mutationId: uuid.v4(),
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
    final customers = ref.watch(customersStreamProvider).valueOrNull ?? const [];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.addNewWorkSite)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedCustomerId,
                        decoration: InputDecoration(
                          labelText: FormValidators.requiredLabel(l10n.customer),
                        ),
                        items: customers
                            .map(
                              (c) => DropdownMenuItem(
                                value: c.id,
                                child: Text(c.fullName),
                              ),
                            )
                            .toList(),
                        onChanged: (v) =>
                            setState(() => _selectedCustomerId = v),
                        validator: (v) => v == null ? l10n.errRequired : null,
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filledTonal(
                      tooltip: l10n.addCustomer,
                      icon: const Icon(Icons.person_add_alt_1_rounded),
                      onPressed: () => context.push(AppRoutes.addCustomer),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _siteNameController,
                  decoration: InputDecoration(
                    labelText: FormValidators.requiredLabel(l10n.siteName),
                  ),
                  validator: (v) => FormValidators.requiredText(
                    v,
                    errRequired: l10n.errRequired,
                    minLength: 2,
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _addressController,
                  decoration: InputDecoration(labelText: l10n.addressLabel),
                ),
                const SizedBox(height: 14),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.calendar_today_rounded),
                    title: Text(l10n.startDate),
                    subtitle: Text(AppDateUtils.formatDisplay(_startDate)),
                    onTap: () => _pickDate(isStart: true),
                  ),
                ),
                const SizedBox(height: 10),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.event_rounded),
                    title: Text(l10n.endDate),
                    subtitle: Text(
                      _endDate != null
                          ? AppDateUtils.formatDisplay(_endDate!)
                          : '-',
                    ),
                    onTap: () => _pickDate(isStart: false),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _rateOverrideController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: l10n.projectRateOverride,
                    prefixText: '₹ ',
                  ),
                  validator: (v) => FormValidators.optionalNonNegativeRupees(
                    v,
                    errInvalidNumber: l10n.errInvalidNumber,
                  ),
                ),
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
