import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../../models/medication.dart';
import '../../models/medication_reminder.dart';
import '../../services/medication_provider.dart';
import '../dialogs.dart';

Future<void> showMedicationDialog(
  BuildContext context, [
  Medication? medication,
]) {
  return showDialog(
    context: context,
    builder: (context) => _MedicationDialog(medication: medication),
  );
}

class _MedicationDialog extends StatefulWidget {
  const _MedicationDialog({this.medication});

  final Medication? medication;

  @override
  State<_MedicationDialog> createState() => _MedicationDialogState();
}

class _MedicationDialogState extends State<_MedicationDialog> {
  late final _name = TextEditingController(text: widget.medication?.name);
  late final _dosage = TextEditingController(text: widget.medication?.dosage);
  late final _frequency =
      TextEditingController(text: widget.medication?.frequency);
  late final _notes = TextEditingController(text: widget.medication?.notes);
  final _times = <TimeOfDay>[];
  var _remindersEnabled = false;
  var _showTimesError = false;

  @override
  void initState() {
    super.initState();
    final id = widget.medication?.id;
    if (id == null) return;
    final reminders = context.read<MedicationProvider>().remindersFor(id);
    _remindersEnabled = reminders.any((reminder) => reminder.enabled);
    _times.addAll(reminders.map(
      (reminder) => TimeOfDay(hour: reminder.hour, minute: reminder.minute),
    ));
    _sortTimes();
  }

  void _sortTimes() => _times.sort(
        (a, b) => a.hour == b.hour
            ? a.minute.compareTo(b.minute)
            : a.hour.compareTo(b.hour),
      );

  @override
  void dispose() {
    _name.dispose();
    _dosage.dispose();
    _frequency.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _addTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked == null || !mounted || _times.contains(picked)) return;
    setState(() {
      _times.add(picked);
      _sortTimes();
      _showTimesError = false;
    });
  }

  Future<bool> _save() async {
    if (_remindersEnabled && _times.isEmpty) {
      setState(() => _showTimesError = true);
      return false;
    }

    final provider = context.read<MedicationProvider>();
    final existing = widget.medication;
    final medication = Medication(
      id: existing?.id,
      name: _name.text.trim(),
      dosage: _dosage.text.trim(),
      frequency: _frequency.text.trim(),
      notes: _notes.text.trim(),
      createdAt: existing?.createdAt ?? DateTime.now(),
      isActive: existing?.isActive ?? true,
    );

    final int id;
    if (existing == null) {
      id = await provider.addMedication(medication);
    } else {
      await provider.updateMedication(medication);
      id = existing.id!;
    }

    await provider.saveReminders(id, [
      for (final time in _times)
        MedicationReminder(
          medicationId: id,
          hour: time.hour,
          minute: time.minute,
          enabled: _remindersEnabled,
        ),
    ]);
    return true;
  }

  Widget _requiredField(
    TextEditingController controller,
    String label,
    String hint,
  ) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label, hintText: hint),
      validator: (text) => (text?.trim().isEmpty ?? true)
          ? AppLocalizations.of(context)!.fieldRequired
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isNew = widget.medication == null;

    return FormDialog(
      title: isNew ? localizations.addMedication : localizations.editMedication,
      submitLabel: localizations.save,
      successMessage: isNew
          ? localizations.medicationAdded
          : localizations.medicationUpdated,
      onSubmit: _save,
      children: [
        _requiredField(
          _name,
          localizations.medicationName,
          localizations.medicationNameHint,
        ),
        _requiredField(
          _dosage,
          localizations.dosage,
          localizations.dosageHint,
        ),
        _requiredField(
          _frequency,
          localizations.frequency,
          localizations.frequencyHint,
        ),
        TextFormField(
          controller: _notes,
          decoration: InputDecoration(
            labelText: localizations.notesOptional,
            hintText: localizations.additionalNotes,
          ),
          maxLines: 2,
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(localizations.reminders),
          value: _remindersEnabled,
          onChanged: (value) => setState(() {
            _remindersEnabled = value;
            _showTimesError = false;
          }),
        ),
        if (_remindersEnabled)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_times.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    _showTimesError
                        ? localizations.addAtLeastOneReminderTime
                        : localizations.noReminderTimes,
                    style: TextStyle(
                      color: _showTimesError
                          ? colors.error
                          : colors.onSurfaceVariant,
                    ),
                  ),
                ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final time in _times)
                    InputChip(
                      label: Text(time.format(context)),
                      onDeleted: () => setState(() => _times.remove(time)),
                    ),
                  ActionChip(
                    avatar: const Icon(Icons.add, size: 18),
                    label: Text(localizations.addReminderTime),
                    onPressed: _addTime,
                  ),
                ],
              ),
            ],
          ),
      ],
    );
  }
}
