import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/constants/app_enums.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 15 — Assign Workers (supports Full Day and Split Shift Morning / Afternoon).
class AssignWorkersScreen extends StatefulWidget {
  const AssignWorkersScreen({super.key, required this.siteId});

  final String siteId;

  @override
  State<AssignWorkersScreen> createState() => _AssignWorkersScreenState();
}

class _AssignWorkersScreenState extends State<AssignWorkersScreen> {
  DateTime _selectedDate = DateTime.now();
  ShiftSlot _selectedSlot = ShiftSlot.fullDay;

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.assignWorkers)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_today_rounded),
                title: Text(l10n.selectDate),
                subtitle: Text(AppDateUtils.formatDisplay(_selectedDate)),
                onTap: _pickDate,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.splitShift,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            SegmentedButton<ShiftSlot>(
              segments: [
                ButtonSegment(
                  value: ShiftSlot.fullDay,
                  label: Text(l10n.shiftFullDay),
                ),
                ButtonSegment(
                  value: ShiftSlot.morning,
                  label: Text(l10n.shiftMorning),
                ),
                ButtonSegment(
                  value: ShiftSlot.afternoon,
                  label: Text(l10n.shiftAfternoon),
                ),
              ],
              selected: {_selectedSlot},
              onSelectionChanged: (set) =>
                  setState(() => _selectedSlot = set.first),
            ),
            Expanded(
              child: EmptyState(
                icon: Icons.group_add_rounded,
                title: l10n.noDataYet,
                message: l10n.comingInNextPhase,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
