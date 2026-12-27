import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../models/weight_reading.dart';
import '../services/weight_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import '../widgets/dialogs.dart';
import '../widgets/forms/weight_dialog.dart';
import '../widgets/reading_card.dart';
import '../widgets/summary_card.dart';

/// The weight page of the Health tab.
class WeightView extends StatelessWidget {
  const WeightView({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Consumer<WeightProvider>(
      builder: (context, provider, child) {
        if (provider.readings.isEmpty) {
          return AppEmptyState(
            icon: Icons.monitor_weight_rounded,
            color: AppColors.weight,
            title: localizations.noWeightReadingsYet,
            message: localizations.tapToAddFirstReading,
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          itemCount: provider.readings.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) return _summary(context, provider);

            final reading = provider.readings[index - 1];
            final muted = Theme.of(context).colorScheme.onSurfaceVariant;
            return ReadingCard(
              color: AppColors.weight,
              value: reading.weightText,
              pills: [
                if (reading.bodyFatPercentage != null)
                  StatusPill(
                    label: localizations.bodyFatValue(
                      reading.bodyFatPercentage!.toStringAsFixed(1),
                    ),
                    color: muted,
                  ),
                if (reading.muscleMass != null)
                  StatusPill(
                    label: localizations.muscleMassValue(
                      '${reading.muscleMass!.toStringAsFixed(1)} '
                      '${reading.unit.displayName}',
                    ),
                    color: muted,
                  ),
              ],
              timestamp: reading.timestamp,
              notes: reading.notes,
              onEdit: () => showWeightDialog(context, reading),
              onDelete: () => showDeleteConfirmation(
                context,
                title: localizations.deleteReading,
                message: localizations
                    .deleteReadingConfirmationGeneric(reading.weightText),
                deletedMessage: localizations.readingDeleted,
                onDelete: () => provider.deleteReading(reading.id!),
              ),
            );
          },
        );
      },
    );
  }

  Widget _summary(BuildContext context, WeightProvider provider) {
    final localizations = AppLocalizations.of(context)!;
    final unit = provider.getMostCommonUnit() ?? WeightUnit.kg;
    final average = provider.getAverageWeight(preferredUnit: unit);
    final changeKg = provider.getWeightChange();
    final change = changeKg == null
        ? null
        : unit == WeightUnit.kg
            ? changeKg
            : changeKg * 2.20462;

    return SummaryCard(
      icon: Icons.monitor_weight_rounded,
      color: AppColors.weight,
      metrics: [
        MetricValue(
          value: average?.toStringAsFixed(1) ?? '--',
          unit: unit.displayName,
          label: localizations.average,
        ),
        MetricValue(
          value: '${provider.getReadingsForLast7Days().length}',
          label: localizations.readings,
        ),
        // Neutral color: whether a gain is good depends on the person.
        if (change != null)
          MetricValue(
            value: formatChange(change),
            label: localizations.weightChange,
          ),
      ],
    );
  }
}

/// A signed one-decimal change, without a sign on zero.
String formatChange(double change) {
  final text = change.toStringAsFixed(1);
  if (text == '0.0' || text == '-0.0') return '0.0';
  return change > 0 ? '+$text' : text;
}
