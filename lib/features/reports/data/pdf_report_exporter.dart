import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'report_models.dart';

/// Generates printable A4 PDF bytes supporting English & Kannada (when
/// `NotoSansKannada-Regular.ttf` / `Bold.ttf` are bundled in `assets/fonts/`).
class PdfReportExporter {
  const PdfReportExporter._();

  static Future<pw.ThemeData?> _tryLoadKannadaTheme() async {
    try {
      final regularData =
          await rootBundle.load('assets/fonts/NotoSansKannada-Regular.ttf');
      final boldData =
          await rootBundle.load('assets/fonts/NotoSansKannada-Bold.ttf');
      return pw.ThemeData.withFont(
        base: pw.Font.ttf(regularData),
        bold: pw.Font.ttf(boldData),
      );
    } catch (_) {
      return null;
    }
  }

  static Future<Uint8List> buildPdf(ReportTableData data) async {
    final theme = data.languageCode == 'kn' ? await _tryLoadKannadaTheme() : null;
    final doc = pw.Document(theme: theme);

    final tableData = <List<String>>[
      ...data.rows,
      if (data.totalsRow != null) data.totalsRow!,
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Text(
            data.title,
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 4),
          pw.Text(data.subtitle, style: const pw.TextStyle(fontSize: 11)),
          pw.SizedBox(height: 14),
          pw.TableHelper.fromTextArray(
            headers: data.headers,
            data: tableData,
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
              fontSize: 10,
            ),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.blue800),
            cellStyle: const pw.TextStyle(fontSize: 9.5),
            cellPadding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 5),
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
          ),
          if (data.footerNote != null) ...[
            pw.SizedBox(height: 12),
            pw.Text(
              data.footerNote!,
              style: pw.TextStyle(
                fontSize: 9.5,
                fontStyle: pw.FontStyle.italic,
                color: PdfColors.grey700,
              ),
            ),
          ],
        ],
      ),
    );

    return doc.save();
  }
}
