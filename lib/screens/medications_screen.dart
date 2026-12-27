import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../models/medication.dart';
import '../services/medication_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import '../widgets/dialogs.dart';
import '../widgets/forms/medication_dialog.dart';
import '../widgets/reading_card.dart';

class MedicationsScreen extends StatefulWidget {
  const MedicationsScreen({super.key});

  @override
  State<MedicationsScreen> createState() => _MedicationsScreenState();
}

class _MedicationsScreenState extends State<MedicationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MedicationProvider>().loadMedications();
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.medications),
      ),
      body: Consumer<MedicationProvider>(
        builder: (context, provider, child) {
          final schedule = provider.getTodaysSchedule();
          final remindersEnabled =
              provider.reminders.any((reminder) => reminder.enabled);

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            children: [
              _buildScheduleCard(provider, schedule),
              if (remindersEnabled && !provider.notificationsAuthorized)
                _buildNotificationWarning(),
              const SizedBox(height: 8),
              if (provider.medications.isEmpty)
                _buildEmptyState()
              else
                ...provider.medications.map(_buildMedicationCard),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showMedicationDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildScheduleCard(
    MedicationProvider provider,
    List<ScheduledDose> schedule,
  ) {
    final localizations = AppLocalizations.of(context)!;

    return AppCard(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const IconChip(
                icon: Icons.today_rounded,
                color: AppColors.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  localizations.todaysSchedule,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          if (schedule.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                localizations.noDosesScheduled,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            )
          else
            ...schedule.map((scheduledDose) {
              final isTaken = scheduledDose.isTaken;
              final color = isTaken ? AppColors.success : AppColors.medication;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Icon(
                      isTaken
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: isTaken
                          ? AppColors.success
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            scheduledDose.medication.name,
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            '${scheduledDose.reminder.timeText} • '
                            '${scheduledDose.medication.dosage}',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 130),
                      child: TextButton(
                        onPressed: () => isTaken
                            ? provider.undoDoseTaken(scheduledDose)
                            : provider.markDoseTaken(scheduledDose),
                        style: TextButton.styleFrom(
                          foregroundColor: color,
                          backgroundColor: AppColors.tint(color, 0.1),
                          minimumSize: const Size(0, 36),
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                        ),
                        child: Text(
                          isTaken
                              ? localizations.undo
                              : localizations.markAsTaken,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _buildNotificationWarning() {
    final localizations = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: colorScheme.errorContainer.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.notifications_off_outlined,
              color: colorScheme.onErrorContainer, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              localizations.notificationsDisabled,
              style: TextStyle(
                color: colorScheme.onErrorContainer,
                fontSize: 13.5,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    final localizations = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: AppEmptyState(
        icon: Icons.medication_rounded,
        color: AppColors.medication,
        title: localizations.noMedicationsYet,
        message: localizations.tapToAddFirstMedication,
        action: FilledButton.tonal(
          onPressed: () => showMedicationDialog(context),
          child: Text(localizations.addMedication),
        ),
      ),
    );
  }

  void _confirmDelete(Medication medication) {
    final localizations = AppLocalizations.of(context)!;
    final provider = context.read<MedicationProvider>();
    showDeleteConfirmation(
      context,
      title: localizations.deleteMedicationTitle,
      message: localizations.deleteMedicationMessage(medication.name),
      deletedMessage: localizations.medicationDeleted,
      onDelete: () => provider.deleteMedication(medication.id!),
    );
  }

  Widget _buildMedicationCard(Medication medication) {
    final localizations = AppLocalizations.of(context)!;
    final reminders = context
        .read<MedicationProvider>()
        .remindersFor(medication.id!)
        .where((reminder) => reminder.enabled)
        .toList();

    return AppCard(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const IconChip(
                icon: Icons.medication_rounded,
                color: AppColors.medication,
                size: 40,
                iconSize: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  medication.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              ItemMenu(
                onEdit: () => showMedicationDialog(context, medication),
                onDelete: () => _confirmDelete(medication),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildInfoRow(localizations.dosage, medication.dosage),
          _buildInfoRow(localizations.frequency, medication.frequency),
          if (reminders.isNotEmpty)
            _buildInfoRow(
              localizations.reminders,
              reminders.map((reminder) => reminder.timeText).join(', '),
            ),
          if (medication.notes.isNotEmpty)
            _buildInfoRow(localizations.notes, medication.notes),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
