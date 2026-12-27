import 'package:flutter/material.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../services/export_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class ExportScreen extends StatefulWidget {
  const ExportScreen({super.key});

  @override
  State<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends State<ExportScreen> {
  final ExportService _exportService = ExportService();
  bool _isExporting = false;

  List<Map<String, dynamic>> _getDataTypes(BuildContext context) => [
        {
          'key': 'all',
          'title': AppLocalizations.of(context)!.allData,
          'description': AppLocalizations.of(context)!.allDataDescription,
          'icon': Icons.folder_open_rounded,
          'color': AppColors.primary,
        },
        {
          'key': 'medications',
          'title': AppLocalizations.of(context)!.medications,
          'description': AppLocalizations.of(context)!.medicationsDescription,
          'icon': Icons.medication_rounded,
          'color': AppColors.medication,
        },
        {
          'key': 'blood_sugar',
          'title': AppLocalizations.of(context)!.bloodSugarReadings,
          'description':
              AppLocalizations.of(context)!.bloodSugarReadingsDescription,
          'icon': Icons.water_drop_rounded,
          'color': AppColors.glucose,
        },
        {
          'key': 'medication_doses',
          'title': AppLocalizations.of(context)!.medicationDoses,
          'description':
              AppLocalizations.of(context)!.medicationDosesDescription,
          'icon': Icons.schedule_rounded,
          'color': AppColors.warning,
        },
        {
          'key': 'blood_pressure',
          'title': AppLocalizations.of(context)!.bloodPressureReadings,
          'description':
              AppLocalizations.of(context)!.bloodPressureReadingsDescription,
          'icon': Icons.favorite_rounded,
          'color': AppColors.bloodPressure,
        },
        {
          'key': 'weight',
          'title': AppLocalizations.of(context)!.weightReadings,
          'description':
              AppLocalizations.of(context)!.weightReadingsDescription,
          'icon': Icons.monitor_weight_rounded,
          'color': AppColors.weight,
        },
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.exportData),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildDataTypesList(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return AppCard(
      padding: const EdgeInsets.all(18.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const IconChip(
                icon: Icons.file_download_rounded,
                color: AppColors.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.exportYourHealthData,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.of(context)!.exportDescription,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.tint(AppColors.primary, 0.08),
              borderRadius: BorderRadius.circular(12),
              border:
                  Border.all(color: AppColors.tint(AppColors.primary, 0.25)),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline,
                    color: Theme.of(context).colorScheme.primary, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    AppLocalizations.of(context)!.pdfFileInfo,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataTypesList() {
    return Column(
      children: _getDataTypes(context)
          .map((dataType) => _buildDataTypeCard(dataType))
          .toList(),
    );
  }

  Widget _buildDataTypeCard(Map<String, dynamic> dataType) {
    return AppCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16.0),
      onTap: _isExporting ? null : () => _exportData(dataType['key']),
      child: Row(
        children: [
          IconChip(
            icon: dataType['icon'],
            color: dataType['color'],
            size: 48,
            iconSize: 24,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dataType['title'],
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  dataType['description'],
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
          if (_isExporting)
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              size: 16,
            ),
        ],
      ),
    );
  }

  Future<void> _exportData(String dataType) async {
    setState(() {
      _isExporting = true;
    });

    try {
      List<String> filePaths;

      if (dataType == 'all') {
        filePaths = await _exportService.exportAllDataToPDF(context);
      } else {
        filePaths =
            await _exportService.exportSingleDataType(dataType, context);
      }

      if (filePaths.isEmpty) {
        if (!mounted) return;
        _showNoDataDialog(dataType);
      } else {
        if (!mounted) return;
        await _exportService.sharePDFFiles(filePaths, context);
        if (!mounted) return;
        _showSuccessSnackBar(filePaths.length);
      }
    } catch (e) {
      if (!mounted) return;
      _showErrorSnackBar(e.toString());
    } finally {
      if (mounted) {
        setState(() {
          _isExporting = false;
        });
      }
    }
  }

  void _showNoDataDialog(String dataType) {
    String message;
    if (dataType == 'all') {
      message = AppLocalizations.of(context)!.noDataFoundToExport;
    } else {
      String dataTypeName = _getDataTypes(context)
          .firstWhere((dt) => dt['key'] == dataType)['title'];
      message =
          AppLocalizations.of(context)!.noDataTypeFoundToExport(dataTypeName);
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.noData),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(AppLocalizations.of(context)!.ok),
          ),
        ],
      ),
    );
  }

  void _showSuccessSnackBar(int fileCount) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          fileCount == 1
              ? AppLocalizations.of(context)!.dataExportedSuccessfully
              : AppLocalizations.of(context)!
                  .filesExportedSuccessfully(fileCount),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showErrorSnackBar(String error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.errorExportingData(error)),
        backgroundColor: Theme.of(context).colorScheme.error,
        duration: const Duration(seconds: 5),
      ),
    );
  }
}
