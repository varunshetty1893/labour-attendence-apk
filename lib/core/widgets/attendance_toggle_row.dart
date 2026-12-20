import 'package:flutter/material.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import '../constants/app_colors.dart';
import '../constants/app_enums.dart';

/// One-tap attendance selector row:
/// Present (Green), Half-Day (Orange), 1.5 Day (Blue), Absent (Red).
/// If [lockedAtSiteName] is non-null, worker is locked because they are already
/// marked Present/Half-Day/1.5x at another work site on this date.
class AttendanceToggleRow extends StatelessWidget {
  const AttendanceToggleRow({
    super.key,
    required this.workerName,
    required this.subtitle,
    required this.status,
    required this.onChanged,
    this.lockedAtSiteName,
  });

  final String workerName;
  final String subtitle;
  final AttendanceStatus status;
  final ValueChanged<AttendanceStatus> onChanged;
  final String? lockedAtSiteName;

  bool get isLocked => lockedAtSiteName != null && lockedAtSiteName!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      color: isLocked ? AppColors.offlineLight : AppColors.surface,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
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
                    ],
                  ),
                ),
                if (isLocked)
                  const Icon(
                    Icons.lock_rounded,
                    color: AppColors.absent,
                    size: 22,
                  ),
              ],
            ),
            if (isLocked) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.absentLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  l10n.lockedAtSite(lockedAtSiteName!),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.absent,
                  ),
                ),
              ),
            ] else ...[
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
                  const SizedBox(width: 6),
                  Expanded(
                    child: _ChoiceButton(
                      label: l10n.statusHalfDay,
                      selected: status == AttendanceStatus.halfDay,
                      color: AppColors.halfDay,
                      lightColor: AppColors.halfDayLight,
                      onTap: () => onChanged(AttendanceStatus.halfDay),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _ChoiceButton(
                      label: l10n.statusOneAndHalf,
                      selected: status == AttendanceStatus.oneAndHalfDay,
                      color: AppColors.primary,
                      lightColor: AppColors.primaryLight,
                      onTap: () => onChanged(AttendanceStatus.oneAndHalfDay),
                    ),
                  ),
                  const SizedBox(width: 6),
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
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? color : color.withValues(alpha: 0.35),
              width: selected ? 2 : 1,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: selected ? Colors.white : color,
            ),
          ),
        ),
      ),
    );
  }
}
