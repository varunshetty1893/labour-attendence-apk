import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 18 — Central Attendance Register (all workers across all sites).
class CentralRegisterScreen extends StatefulWidget {
  const CentralRegisterScreen({super.key});

  @override
  State<CentralRegisterScreen> createState() => _CentralRegisterScreenState();
}

class _CentralRegisterScreenState extends State<CentralRegisterScreen> {
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.centralRegister)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChip(
                    label: Text(l10n.all),
                    selected: _filter == 'all',
                    onSelected: (_) => setState(() => _filter = 'all'),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: Text(l10n.presentWorkers),
                    selected: _filter == 'present',
                    onSelected: (_) => setState(() => _filter = 'present'),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: Text(l10n.halfDayWorkers),
                    selected: _filter == 'half_day',
                    onSelected: (_) => setState(() => _filter = 'half_day'),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: Text(l10n.absentWorkers),
                    selected: _filter == 'absent',
                    onSelected: (_) => setState(() => _filter = 'absent'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: EmptyState(
                icon: Icons.table_chart_outlined,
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
