import 'dart:typed_data';
import 'package:excel/excel.dart';
import 'report_models.dart';

/// Generates `.xlsx` workbook bytes with clean title, header, data rows, and totals.
class ExcelReportExporter {
  const ExcelReportExporter._();

  static Uint8List buildExcel(ReportTableData data) {
    final excel = Excel.createExcel();
    final sheetName = excel.getDefaultSheet() ?? 'Report';
    final sheet = excel[sheetName];

    final headerStyle = CellStyle(bold: true);
    sheet.appendRow([TextCellValue(data.title)]);
    sheet.appendRow([TextCellValue(data.subtitle)]);
    sheet.appendRow([TextCellValue('')]);

    final headerRowIndex = sheet.maxRows;
    sheet.appendRow(data.headers.map(TextCellValue.new).toList());
    for (var col = 0; col < data.headers.length; col++) {
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: col, rowIndex: headerRowIndex))
          .cellStyle = headerStyle;
    }

    for (final row in data.rows) {
      sheet.appendRow(row.map(TextCellValue.new).toList());
    }

    if (data.totalsRow != null) {
      final totalRowIndex = sheet.maxRows;
      sheet.appendRow(data.totalsRow!.map(TextCellValue.new).toList());
      for (var col = 0; col < data.totalsRow!.length; col++) {
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: col, rowIndex: totalRowIndex))
            .cellStyle = headerStyle;
      }
    }

    if (data.footerNote != null) {
      sheet.appendRow([TextCellValue('')]);
      sheet.appendRow([TextCellValue(data.footerNote!)]);
    }

    final encoded = excel.encode();
    return Uint8List.fromList(encoded ?? const []);
  }
}
