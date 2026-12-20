import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/big_button.dart';

/// Screen 26 — PDF / Excel Export.
class ExportReportScreen extends StatefulWidget {
  const ExportReportScreen({super.key});

  @override
  State<ExportReportScreen> createState() => _ExportReportScreenState();
}

class _ExportReportScreenState extends State<ExportReportScreen> {
  String _reportLang = 'en';

  void _showPhaseNote() {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.comingInNextPhase)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.exportTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.reportLanguage,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'en', label: Text(l10n.languageEnglish)),
                ButtonSegment(value: 'kn', label: Text(l10n.languageKannada)),
              ],
              selected: {_reportLang},
              onSelectionChanged: (s) => setState(() => _reportLang = s.first),
            ),
            const SizedBox(height: 24),
            BigButton(
              label: l10n.exportPdf,
              icon: Icons.picture_as_pdf_rounded,
              backgroundColor: AppColors.absent,
              onPressed: _showPhaseNote,
            ),
            const SizedBox(height: 12),
            BigButton(
              label: l10n.exportExcel,
              icon: Icons.grid_on_rounded,
              backgroundColor: AppColors.present,
              onPressed: _showPhaseNote,
            ),
          ],
        ),
      ),
    );
  }
}
