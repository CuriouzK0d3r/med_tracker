import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../models/blood_sugar_reading.dart';
import '../models/blood_pressure_reading.dart';
import '../models/weight_reading.dart';
import 'database_service.dart';

class ExportService {
  static final ExportService _instance = ExportService._internal();
  factory ExportService() => _instance;
  ExportService._internal();

  final DatabaseService _databaseService = DatabaseService();

  Future<List<String>> exportAllDataToPDF(BuildContext context) async {
    final List<String> filePaths = [];

    try {
      // Export each data type to separate PDF files
      final medicationsPath = await _exportMedications(context);
      if (medicationsPath != null) filePaths.add(medicationsPath);
      if (!context.mounted) return filePaths;

      final bloodSugarPath = await _exportBloodSugarReadings(context);
      if (bloodSugarPath != null) filePaths.add(bloodSugarPath);
      if (!context.mounted) return filePaths;

      final medicationDosesPath = await _exportMedicationDoses(context);
      if (medicationDosesPath != null) filePaths.add(medicationDosesPath);
      if (!context.mounted) return filePaths;

      final bloodPressurePath = await _exportBloodPressureReadings(context);
      if (bloodPressurePath != null) filePaths.add(bloodPressurePath);
      if (!context.mounted) return filePaths;

      final weightPath = await _exportWeightReadings(context);
      if (weightPath != null) filePaths.add(weightPath);
    } catch (e) {
      debugPrint('Error exporting data: $e');
      rethrow;
    }

    return filePaths;
  }

  // Add font loading for Greek and other languages
  Future<pw.Font> _loadFont() async {
    try {
      // Try to load a system font that supports Greek characters
      final fontData = await rootBundle.load('assets/fonts/Roboto-Regular.ttf');
      return pw.Font.ttf(fontData);
    } catch (e) {
      // Fallback to default font if custom font is not available
      return pw.Font.helvetica();
    }
  }

  Future<String?> _exportMedications(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final medications = await _databaseService.getMedications();

      if (medications.isEmpty) return null;

      final pdf = pw.Document();
      final font = await _loadFont();

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          theme: pw.ThemeData.withFont(
            base: font,
            bold: font,
          ),
          build: (pw.Context pdfContext) {
            return [
              pw.Header(
                level: 0,
                child: pw.Text(l10n.medicationsReport,
                    style: pw.TextStyle(
                        fontSize: 20,
                        fontWeight: pw.FontWeight.bold,
                        font: font)),
              ),
              pw.SizedBox(height: 20),
              pw.TableHelper.fromTextArray(
                context: pdfContext,
                data: [
                  [
                    l10n.id,
                    l10n.name,
                    l10n.dosage,
                    l10n.frequency,
                    l10n.notes,
                    l10n.createdDate,
                    l10n.isActive
                  ],
                  ...medications.map((medication) => [
                        medication.id?.toString() ?? '',
                        medication.name,
                        medication.dosage,
                        medication.frequency,
                        medication.notes,
                        DateFormat('yyyy-MM-dd HH:mm:ss')
                            .format(medication.createdAt),
                        medication.isActive ? l10n.yes : l10n.no,
                      ]),
                ],
                headerStyle:
                    pw.TextStyle(fontWeight: pw.FontWeight.bold, font: font),
                cellStyle: pw.TextStyle(font: font),
                cellAlignment: pw.Alignment.centerLeft,
                cellPadding: const pw.EdgeInsets.all(5),
              ),
            ];
          },
        ),
      );

      return await _savePDFFile('medications', pdf);
    } catch (e) {
      debugPrint('Error exporting medications: $e');
      return null;
    }
  }

  Future<String?> _exportBloodSugarReadings(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final readings = await _databaseService.getBloodSugarReadings();

      if (readings.isEmpty) return null;

      final pdf = pw.Document();
      final font = await _loadFont();

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          theme: pw.ThemeData.withFont(
            base: font,
            bold: font,
          ),
          build: (pw.Context pdfContext) {
            return [
              pw.Header(
                level: 0,
                child: pw.Text(l10n.bloodSugarReadingsReport,
                    style: pw.TextStyle(
                        fontSize: 20,
                        fontWeight: pw.FontWeight.bold,
                        font: font)),
              ),
              pw.SizedBox(height: 20),
              pw.TableHelper.fromTextArray(
                context: pdfContext,
                data: [
                  [
                    l10n.id,
                    l10n.glucoseMgDl,
                    l10n.date,
                    l10n.time,
                    l10n.type,
                    l10n.notes
                  ],
                  ...readings.map((reading) => [
                        reading.id?.toString() ?? '',
                        reading.glucose.toString(),
                        DateFormat('yyyy-MM-dd').format(reading.timestamp),
                        DateFormat('HH:mm:ss').format(reading.timestamp),
                        reading.type.getLocalizedDisplayName(context),
                        reading.notes ?? '',
                      ]),
                ],
                headerStyle:
                    pw.TextStyle(fontWeight: pw.FontWeight.bold, font: font),
                cellStyle: pw.TextStyle(font: font),
                cellAlignment: pw.Alignment.centerLeft,
                cellPadding: const pw.EdgeInsets.all(5),
              ),
            ];
          },
        ),
      );

      return await _savePDFFile('blood_sugar_readings', pdf);
    } catch (e) {
      debugPrint('Error exporting blood sugar readings: $e');
      return null;
    }
  }

  Future<String?> _exportMedicationDoses(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final doses = await _databaseService.getMedicationDoses();

      if (doses.isEmpty) return null;

      // Get all medications to create a lookup map
      final medications = await _databaseService.getMedications();
      final medicationMap = {for (var med in medications) med.id: med.name};

      final pdf = pw.Document();
      final font = await _loadFont();

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          theme: pw.ThemeData.withFont(
            base: font,
            bold: font,
          ),
          build: (pw.Context pdfContext) {
            return [
              pw.Header(
                level: 0,
                child: pw.Text(l10n.medicationDosesReport,
                    style: pw.TextStyle(
                        fontSize: 20,
                        fontWeight: pw.FontWeight.bold,
                        font: font)),
              ),
              pw.SizedBox(height: 20),
              pw.TableHelper.fromTextArray(
                context: pdfContext,
                data: [
                  [
                    l10n.id,
                    l10n.medicationName,
                    l10n.scheduledDate,
                    l10n.scheduledTime,
                    l10n.takenDate,
                    l10n.takenTime,
                    l10n.isTaken,
                    l10n.notes
                  ],
                  ...doses.map((dose) => [
                        dose.id?.toString() ?? '',
                        medicationMap[dose.medicationId] ??
                            l10n.unknownMedication,
                        DateFormat('yyyy-MM-dd').format(dose.scheduledTime),
                        DateFormat('HH:mm:ss').format(dose.scheduledTime),
                        dose.takenTime != null
                            ? DateFormat('yyyy-MM-dd').format(dose.takenTime!)
                            : '',
                        dose.takenTime != null
                            ? DateFormat('HH:mm:ss').format(dose.takenTime!)
                            : '',
                        dose.isTaken ? l10n.yes : l10n.no,
                        dose.notes ?? '',
                      ]),
                ],
                headerStyle:
                    pw.TextStyle(fontWeight: pw.FontWeight.bold, font: font),
                cellStyle: pw.TextStyle(font: font),
                cellAlignment: pw.Alignment.centerLeft,
                cellPadding: const pw.EdgeInsets.all(5),
              ),
            ];
          },
        ),
      );

      return await _savePDFFile('medication_doses', pdf);
    } catch (e) {
      debugPrint('Error exporting medication doses: $e');
      return null;
    }
  }

  Future<String?> _exportBloodPressureReadings(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final readings = await _databaseService.getBloodPressureReadings();

      if (readings.isEmpty) return null;

      final pdf = pw.Document();
      final font = await _loadFont();

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          theme: pw.ThemeData.withFont(
            base: font,
            bold: font,
          ),
          build: (pw.Context pdfContext) {
            return [
              pw.Header(
                level: 0,
                child: pw.Text(l10n.bloodPressureReadingsReport,
                    style: pw.TextStyle(
                        fontSize: 20,
                        fontWeight: pw.FontWeight.bold,
                        font: font)),
              ),
              pw.SizedBox(height: 20),
              pw.TableHelper.fromTextArray(
                context: pdfContext,
                data: [
                  [
                    l10n.id,
                    l10n.systolicMmHg,
                    l10n.diastolicMmHg,
                    l10n.heartRateBpm,
                    l10n.date,
                    l10n.time,
                    l10n.context,
                    l10n.category,
                    l10n.notes
                  ],
                  ...readings.map((reading) => [
                        reading.id?.toString() ?? '',
                        reading.systolic.toString(),
                        reading.diastolic.toString(),
                        reading.heartRate?.toString() ?? '',
                        DateFormat('yyyy-MM-dd').format(reading.timestamp),
                        DateFormat('HH:mm:ss').format(reading.timestamp),
                        reading.context.getLocalizedDisplayName(context),
                        reading.category.getLocalizedName(context),
                        reading.notes ?? '',
                      ]),
                ],
                headerStyle:
                    pw.TextStyle(fontWeight: pw.FontWeight.bold, font: font),
                cellStyle: pw.TextStyle(font: font),
                cellAlignment: pw.Alignment.centerLeft,
                cellPadding: const pw.EdgeInsets.all(5),
              ),
            ];
          },
        ),
      );

      return await _savePDFFile('blood_pressure_readings', pdf);
    } catch (e) {
      debugPrint('Error exporting blood pressure readings: $e');
      return null;
    }
  }

  Future<String?> _exportWeightReadings(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final readings = await _databaseService.getWeightReadings();

      if (readings.isEmpty) return null;

      final pdf = pw.Document();
      final font = await _loadFont();

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          theme: pw.ThemeData.withFont(
            base: font,
            bold: font,
          ),
          build: (pw.Context pdfContext) {
            return [
              pw.Header(
                level: 0,
                child: pw.Text(l10n.weightReadingsReport,
                    style: pw.TextStyle(
                        fontSize: 20,
                        fontWeight: pw.FontWeight.bold,
                        font: font)),
              ),
              pw.SizedBox(height: 20),
              pw.TableHelper.fromTextArray(
                context: pdfContext,
                data: [
                  [
                    l10n.id,
                    l10n.weight,
                    l10n.unit,
                    l10n.date,
                    l10n.time,
                    l10n.bodyFatPercentage,
                    l10n.muscleMass,
                    l10n.notes
                  ],
                  ...readings.map((reading) => [
                        reading.id?.toString() ?? '',
                        reading.weight.toString(),
                        reading.unit.displayName,
                        DateFormat('yyyy-MM-dd').format(reading.timestamp),
                        DateFormat('HH:mm:ss').format(reading.timestamp),
                        reading.bodyFatPercentage?.toString() ?? '',
                        reading.muscleMass?.toString() ?? '',
                        reading.notes ?? '',
                      ]),
                ],
                headerStyle:
                    pw.TextStyle(fontWeight: pw.FontWeight.bold, font: font),
                cellStyle: pw.TextStyle(font: font),
                cellAlignment: pw.Alignment.centerLeft,
                cellPadding: const pw.EdgeInsets.all(5),
              ),
            ];
          },
        ),
      );

      return await _savePDFFile('weight_readings', pdf);
    } catch (e) {
      debugPrint('Error exporting weight readings: $e');
      return null;
    }
  }

  Future<String> _savePDFFile(String fileName, pw.Document pdf) async {
    final directory = await getTemporaryDirectory();
    final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final filePath = '${directory.path}/med_tracker_${fileName}_$timestamp.pdf';

    final file = File(filePath);
    await file.writeAsBytes(await pdf.save());

    return filePath;
  }

  Future<void> sharePDFFiles(
      List<String> filePaths, BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;

    if (filePaths.isEmpty) {
      throw Exception(l10n.noDataToExport);
    }

    final files = filePaths.map((path) => XFile(path)).toList();

    await SharePlus.instance.share(
      ShareParams(
        files: files,
        text:
            '${l10n.medTrackerDataExport} - ${DateFormat('yyyy-MM-dd').format(DateTime.now())}',
        subject: l10n.medTrackerDataExport,
      ),
    );
  }

  Future<List<String>> exportSingleDataType(
      String dataType, BuildContext context) async {
    final List<String> filePaths = [];

    try {
      String? filePath;

      switch (dataType) {
        case 'medications':
          filePath = await _exportMedications(context);
          break;
        case 'blood_sugar':
          filePath = await _exportBloodSugarReadings(context);
          break;
        case 'medication_doses':
          filePath = await _exportMedicationDoses(context);
          break;
        case 'blood_pressure':
          filePath = await _exportBloodPressureReadings(context);
          break;
        case 'weight':
          filePath = await _exportWeightReadings(context);
          break;
        default:
          throw Exception('Unknown data type: $dataType');
      }

      if (filePath != null) {
        filePaths.add(filePath);
      }
    } catch (e) {
      debugPrint('Error exporting $dataType: $e');
      rethrow;
    }

    return filePaths;
  }
}
