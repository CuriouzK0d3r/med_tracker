import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../models/blood_sugar_reading.dart';
import '../services/blood_sugar_provider.dart';
import '../theme/app_theme.dart';
import '../theme/status_colors.dart';
import '../widgets/app_widgets.dart';
import '../widgets/dialogs.dart';
import '../widgets/forms/glucose_dialog.dart';
import '../widgets/reading_card.dart';
import '../widgets/summary_card.dart';

/// The blood sugar page of the Health tab.
class BloodSugarView extends StatelessWidget {
  const BloodSugarView({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Consumer<BloodSugarProvider>(
      builder: (context, provider, child) {
        if (provider.readings.isEmpty) {
          return AppEmptyState(
            icon: Icons.water_drop_rounded,
            color: AppColors.glucose,
            title: localizations.noBloodSugarReadingsYet,
            message: localizations.tapToAddFirstReading,
          );
        }

        return ListView.builder(
          // Bottom space keeps the add button off the last item's menu.
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          itemCount: provider.readings.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) return _summary(context, provider);

            final reading = provider.readings[index - 1];
            final color = glucoseStatus(reading.glucose).color(context);
            final value = reading.glucose.toStringAsFixed(0);
            return ReadingCard(
              color: color,
              value: '$value mg/dL',
              pills: [
                StatusPill(
                  label: reading.type.getLocalizedDisplayName(context),
                  color: color,
                ),
              ],
              timestamp: reading.timestamp,
              notes: reading.notes,
              onEdit: () => showGlucoseDialog(context, reading),
              onDelete: () => showDeleteConfirmation(
                context,
                title: localizations.deleteReading,
                message: localizations.deleteReadingConfirmation(value),
                deletedMessage: localizations.readingDeleted,
                onDelete: () => provider.deleteReading(reading.id!),
              ),
            );
          },
        );
      },
    );
  }

  Widget _summary(BuildContext context, BloodSugarProvider provider) {
    final localizations = AppLocalizations.of(context)!;
    final average = provider.getAverageGlucose();
    final recent = provider.getReadingsForLast7Days();

    return SummaryCard(
      icon: Icons.water_drop_rounded,
      color: AppColors.glucose,
      metrics: [
        MetricValue(
          value: average?.toStringAsFixed(0) ?? '--',
          unit: 'mg/dL',
          label: localizations.average,
          color: average == null ? null : glucoseStatus(average).color(context),
        ),
        MetricValue(
          value: '${recent.length}',
          label: localizations.readings,
        ),
        if (recent.isNotEmpty)
          MetricValue(
            value: recent
                .map((r) => r.glucose)
                .reduce((a, b) => a > b ? a : b)
                .toStringAsFixed(0),
            label: localizations.highest,
          ),
      ],
    );
  }
}
