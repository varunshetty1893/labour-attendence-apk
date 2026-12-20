import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/big_button.dart';

/// Screen 13 — Add Work Site.
class AddWorkSiteScreen extends StatefulWidget {
  const AddWorkSiteScreen({super.key});

  @override
  State<AddWorkSiteScreen> createState() => _AddWorkSiteScreenState();
}

class _AddWorkSiteScreenState extends State<AddWorkSiteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _customerController = TextEditingController();
  final _siteNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _rateOverrideController = TextEditingController();
  DateTime _startDate = DateTime.now();
  DateTime? _endDate;

  @override
  void dispose() {
    _customerController.dispose();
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
      appBar: AppBar(title: Text(l10n.addNewWorkSite)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _customerController,
                  decoration: InputDecoration(
                    labelText: l10n.customerName,
                    suffixIcon: IconButton(
                      tooltip: l10n.addCustomer,
                      icon: const Icon(Icons.person_add_alt_1_rounded),
                      onPressed: () => context.push(AppRoutes.addCustomer),
                    ),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? l10n.errRequired : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _siteNameController,
                  decoration: InputDecoration(labelText: l10n.siteName),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? l10n.errRequired : null,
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
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: l10n.projectRateOverride,
                    prefixText: '₹ ',
                  ),
                ),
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
