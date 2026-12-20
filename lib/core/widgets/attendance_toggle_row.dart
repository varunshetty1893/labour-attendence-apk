import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../constants/app_colors.dart';
import '../constants/app_enums.dart';

/// One-tap large attendance selector row (Green Present / Orange Half-Day / Red Absent).
class AttendanceToggleRow extends StatelessWidget {
  const AttendanceToggleRow({
    super.key,
    required this.workerName,
    required this.subtitle,
    required this.status,
    required this.onChanged,
  });

  final String workerName;
  final String subtitle;
  final AttendanceStatus status;
  final ValueChanged<AttendanceStatus> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              workerName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _ChoiceButton(
                    label: l10n.statusPresent,
                    selected: status == AttendanceStatus.present,
                    color: AppColors.present,
                    lightColor: AppColors.presentLight,
                    onTap: () => onChanged(AttendanceStatus.present),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ChoiceButton(
                    label: l10n.statusHalfDay,
                    selected: status == AttendanceStatus.halfDay,
                    color: AppColors.halfDay,
                    lightColor: AppColors.halfDayLight,
                    onTap: () => onChanged(AttendanceStatus.halfDay),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ChoiceButton(
                    label: l10n.statusAbsent,
                    selected: status == AttendanceStatus.absent,
                    color: AppColors.absent,
                    lightColor: AppColors.absentLight,
                    onTap: () => onChanged(AttendanceStatus.absent),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.label,
    required this.selected,
    required this.color,
    required this.lightColor,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color color;
  final Color lightColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? color : lightColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          constraints: const BoxConstraints(minHeight: 50),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? color : color.withOpacity(0.35),
              width: selected ? 2 : 1,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: selected ? Colors.white : color,
            ),
          ),
        ),
      ),
    );
  }
}
