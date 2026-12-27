import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../models/blood_pressure_reading.dart';
import '../services/blood_pressure_provider.dart';
import '../theme/app_theme.dart';
import '../theme/status_colors.dart';
import '../widgets/app_widgets.dart';
import '../widgets/dialogs.dart';
import '../widgets/forms/pressure_dialog.dart';
import '../widgets/reading_card.dart';
import '../widgets/summary_card.dart';

/// The blood pressure page of the Health tab.
class BloodPressureView extends StatelessWidget {
  const BloodPressureView({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Consumer<BloodPressureProvider>(
      builder: (context, provider, child) {
        if (provider.readings.isEmpty) {
          return AppEmptyState(
            icon: Icons.favorite_rounded,
            color: AppColors.bloodPressure,
            title: localizations.noBloodPressureReadingsYet,
            message: localizations.tapToAddFirstReading,
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          itemCount: provider.readings.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) return _summary(context, provider);

            final reading = provider.readings[index - 1];
            final color = categoryStatus(reading.category).color(context);
            return ReadingCard(
              color: color,
              value: reading.pressureText,
              pills: [
                StatusPill(
                  label: reading.context.getLocalizedShortName(context),
                  color: color,
                ),
                if (reading.heartRate != null)
                  StatusPill(
                    icon: Icons.favorite_rounded,
                    label: '${reading.heartRate} ${localizations.bpm}',
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              ],
              timestamp: reading.timestamp,
              status: reading.category.getLocalizedName(context),
              notes: reading.notes,
              onEdit: () => showPressureDialog(context, reading),
              onDelete: () => showDeleteConfirmation(
                context,
                title: localizations.deleteReading,
                message: localizations
                    .deleteReadingConfirmationGeneric(reading.pressureText),
                deletedMessage: localizations.readingDeleted,
                onDelete: () => provider.deleteReading(reading.id!),
              ),
            );
          },
        );
      },
    );
  }

  Widget _summary(BuildContext context, BloodPressureProvider provider) {
    final localizations = AppLocalizations.of(context)!;
    final average = provider.getAverageBloodPressure();
    final heartRate = provider.getAverageHeartRate();

    Color? averageColor;
    if (average != null) {
      final reading = BloodPressureReading(
        systolic: average['systolic']!.toInt(),
        diastolic: average['diastolic']!.toInt(),
        timestamp: DateTime.now(),
        context: PressureContext.resting,
      );
      averageColor = categoryStatus(reading.category).color(context);
    }

    return SummaryCard(
      icon: Icons.favorite_rounded,
      color: AppColors.bloodPressure,
      metrics: [
        MetricValue(
          value: average == null
              ? '--/--'
              : '${average['systolic']!.toStringAsFixed(0)}/'
                  '${average['diastolic']!.toStringAsFixed(0)}',
          label: localizations.averageBP,
          color: averageColor,
        ),
        MetricValue(
          value: '${provider.getReadingsForLast7Days().length}',
          label: localizations.readings,
        ),
        if (heartRate != null)
          MetricValue(
            value: heartRate.toStringAsFixed(0),
            unit: localizations.bpm,
            label: localizations.avgHeartRate,
          ),
      ],
    );
  }
}
