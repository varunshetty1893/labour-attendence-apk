import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/money_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../data/excel_report_exporter.dart';
import '../data/pdf_report_exporter.dart';
import '../data/report_models.dart';

/// Screen 26 — PDF / Excel Export (wired to PdfReportExporter & ExcelReportExporter).
class ExportReportScreen extends ConsumerStatefulWidget {
  const ExportReportScreen({super.key});

  @override
  ConsumerState<ExportReportScreen> createState() => _ExportReportScreenState();
}

class _ExportReportScreenState extends ConsumerState<ExportReportScreen> {
  String _reportLang = 'en';
  bool _isExporting = false;

  Future<ReportTableData> _buildWorkersSummaryReport() async {
    final l10n = AppLocalizations.of(context);
    final workers = ref.read(workersStreamProvider).valueOrNull ?? const [];
    final isKn = _reportLang == 'kn';

    return ReportTableData(
      title: isKn ? 'ಪೇಂಟ್‌ಟ್ರ್ಯಾಕ್ ವರದಿ' : l10n.appName,
      subtitle: AppDateUtils.formatDisplay(DateTime.now()),
      languageCode: _reportLang,
      headers: isKn
          ? ['ಐಡಿ', 'ಹೆಸರು', 'ಗ್ರಾಹಕ ದರ', 'ಕೂಲಿ', 'ಕಮಿಷನ್']
          : ['ID', 'Name', 'Customer Rate', 'Worker Wage', 'Commission'],
      rows: workers
          .map(
            (w) => [
              w.workerCode,
              w.fullName,
              MoneyUtils.formatPaise(w.customerRatePaise),
              MoneyUtils.formatPaise(w.workerRatePaise),
              MoneyUtils.formatPaise(w.commissionRatePaise),
            ],
          )
          .toList(),
    );
  }

  Future<void> _exportPdf() async {
    if (_isExporting) return;
    setState(() => _isExporting = true);
    try {
      final data = await _buildWorkersSummaryReport();
      final bytes = await PdfReportExporter.buildPdf(data);
      await Printing.sharePdf(
        bytes: bytes,
        filename: 'painttrack_report_${AppDateUtils.toIsoDate(DateTime.now())}.pdf',
      );
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  Future<void> _exportExcel() async {
    if (_isExporting) return;
    setState(() => _isExporting = true);
    try {
      final data = await _buildWorkersSummaryReport();
      final bytes = ExcelReportExporter.buildExcel(data);
      await Share.shareXFiles(
        [
          XFile.fromData(
            bytes,
            mimeType:
                'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
            name: 'painttrack_report_${AppDateUtils.toIsoDate(DateTime.now())}.xlsx',
          ),
        ],
      );
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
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
              isLoading: _isExporting,
              onPressed: _exportPdf,
            ),
            const SizedBox(height: 12),
            BigButton(
              label: l10n.exportExcel,
              icon: Icons.grid_on_rounded,
              backgroundColor: AppColors.present,
              isLoading: _isExporting,
              onPressed: _exportExcel,
            ),
          ],
        ),
      ),
    );
  }
}
