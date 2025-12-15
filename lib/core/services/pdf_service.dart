import 'dart:typed_data';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:psitech_peru/data/local/app_database.dart';

@lazySingleton
class PdfService {

  // Método para el informe de un solo paciente
  Future<Uint8List> generatePatientReport(Patient patient, List<TestResult> tests) async {
    final pdf = pw.Document();
    final theme = pw.ThemeData.withFont(
      base: await PdfGoogleFonts.robotoRegular(),
      bold: await PdfGoogleFonts.robotoBold(),
      italic: await PdfGoogleFonts.robotoItalic(),
      boldItalic: await PdfGoogleFonts.robotoBoldItalic(),
    );

    pdf.addPage(
      pw.MultiPage(
        theme: theme,
        pageFormat: PdfPageFormat.a4,
        header: (pw.Context context) => _buildHeader(context, 'Informe de Paciente'),
        footer: (pw.Context context) => _buildFooter(context),
        build: (pw.Context context) {
          return [
            pw.Header(level: 1, text: '${patient.firstName} ${patient.lastName}'),
            pw.SizedBox(height: 20),
            _buildPatientInfo(patient),
            pw.SizedBox(height: 20),
            pw.Header(level: 1, text: 'Resultados de Tests Psicológicos'),
            _buildTestsTable(tests),
          ];
        },
      ),
    );

    return pdf.save();
  }

  pw.Widget _buildHeader(pw.Context context, String title) {
    return pw.Container(
        alignment: pw.Alignment.centerRight,
        child: pw.Text(title, style: pw.Theme.of(context).header3)
    );
  }

  pw.Widget _buildFooter(pw.Context context) {
    return pw.Container(
      alignment: pw.Alignment.center,
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text('Generado por PsiTech Perú', style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.grey)),
          pw.Text('Página ${context.pageNumber} de ${context.pagesCount}', style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.grey)),
        ]
      )
    );
  }

  pw.Widget _buildPatientInfo(Patient patient) {
    return pw.Table.fromTextArray(
      cellPadding: const pw.EdgeInsets.all(5),
      cellStyle: const pw.TextStyle(fontSize: 10),
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
      cellAlignments: { 0: pw.Alignment.centerLeft, 1: pw.Alignment.centerLeft },
      data: [
        ['DNI:', patient.dni],
        ['Fecha de Nacimiento:', patient.birthDate != null ? DateFormat.yMMMd('es').format(patient.birthDate!) : 'N/A'],
        ['Teléfono:', patient.phone ?? 'N/A'],
        ['Email:', patient.email ?? 'N/A'],
        ['Notas Adicionales:', patient.notes ?? 'Sin notas.'],
      ],
    );
  }

  pw.Widget _buildTestsTable(List<TestResult> tests) {
    if (tests.isEmpty) {
      return pw.Padding(
        padding: const pw.EdgeInsets.all(10),
        child: pw.Text('El paciente no tiene tests registrados.', style: pw.TextStyle(fontStyle: pw.FontStyle.italic))
      );
    }

    final headers = ['Fecha', 'Nombre del Test', 'Puntaje', 'Diagnóstico / Observaciones'];
    final data = tests.map((test) => [
      DateFormat.yMd('es').format(test.testDate),
      test.testName,
      test.score,
      test.diagnosis ?? 'N/A',
    ]).toList();

    return pw.Table.fromTextArray(
      headers: headers,
      data: data,
      border: pw.TableBorder.all(),
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.white),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.blue600),
      cellHeight: 30,
      // Corrección aplicada aquí:
      cellVerticalAlignment: pw.TableCellVerticalAlignment.middle, 
      cellAlignments: {
        0: pw.Alignment.centerLeft,
        1: pw.Alignment.centerLeft,
        2: pw.Alignment.center,
        3: pw.Alignment.centerLeft,
      },
    );
  }
}
