import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/empty_state.dart';

/// Screen 16 — Date Selection & Active Work Sites Hub.
class AttendanceHubScreen extends StatefulWidget {
  const AttendanceHubScreen({super.key});

  @override
  State<AttendanceHubScreen> createState() => _AttendanceHubScreenState();
}

class _AttendanceHubScreenState extends State<AttendanceHubScreen> {
  DateTime _selectedDate = DateTime.now();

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
    final localeCode = Localizations.localeOf(context).languageCode;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navAttendance)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left_rounded, size: 30),
                      onPressed: () => setState(
                        () => _selectedDate =
                            _selectedDate.subtract(const Duration(days: 1)),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: _pickDate,
                        child: Column(
                          children: [
                            Text(
                              AppDateUtils.formatDisplay(_selectedDate),
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              AppDateUtils.formatDayName(
                                _selectedDate,
                                locale: localeCode,
                              ),
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_right_rounded, size: 30),
                      onPressed: () => setState(
                        () => _selectedDate =
                            _selectedDate.add(const Duration(days: 1)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: BigButton(
                    label: l10n.centralRegister,
                    isOutlined: true,
                    icon: Icons.table_chart_outlined,
                    onPressed: () => context.push(AppRoutes.centralRegister),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: BigButton(
                    label: l10n.dailySummary,
                    isOutlined: true,
                    icon: Icons.summarize_outlined,
                    onPressed: () => context.push(AppRoutes.dailySummary),
                  ),
                ),
              ],
            ),
            Expanded(
              child: EmptyState(
                icon: Icons.home_work_outlined,
                title: l10n.noDataYet,
                message: l10n.comingInNextPhase,
                actionLabel: l10n.addNewWorkSite,
                onAction: () => context.push(AppRoutes.addWorkSite),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
