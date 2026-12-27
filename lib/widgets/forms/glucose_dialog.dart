import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../../models/blood_sugar_reading.dart';
import '../../services/blood_sugar_provider.dart';
import '../dialogs.dart';
import '../formatting.dart';

Future<void> showGlucoseDialog(
  BuildContext context, [
  BloodSugarReading? reading,
]) {
  return showDialog(
    context: context,
    builder: (context) => _GlucoseDialog(reading: reading),
  );
}

class _GlucoseDialog extends StatefulWidget {
  const _GlucoseDialog({this.reading});

  final BloodSugarReading? reading;

  @override
  State<_GlucoseDialog> createState() => _GlucoseDialogState();
}

class _GlucoseDialogState extends State<_GlucoseDialog> {
  late final _glucose = TextEditingController(
    text: widget.reading == null ? '' : formatInput(widget.reading!.glucose),
  );
  late final _notes = TextEditingController(text: widget.reading?.notes ?? '');
  late DateTime _timestamp = widget.reading?.timestamp ?? DateTime.now();
  late ReadingType _type = widget.reading?.type ?? ReadingType.random;

  @override
  void dispose() {
    _glucose.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<bool> _save() async {
    final provider = context.read<BloodSugarProvider>();
    final reading = BloodSugarReading(
      id: widget.reading?.id,
      glucose: parseDecimal(_glucose.text)!,
      type: _type,
      timestamp: _timestamp,
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
    );
    widget.reading == null
        ? await provider.addReading(reading)
        : await provider.updateReading(reading);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final isNew = widget.reading == null;

    return FormDialog(
      title: isNew
          ? localizations.addBloodSugarReading
          : localizations.editReading,
      submitLabel: isNew ? localizations.add : localizations.save,
      successMessage: isNew
          ? localizations.readingAddedSuccessfully
          : localizations.readingUpdatedSuccessfully,
      onSubmit: _save,
      children: [
        TextFormField(
          controller: _glucose,
          decoration: InputDecoration(
            labelText: localizations.glucoseLevelLabel,
            hintText: localizations.glucoseLevelHint,
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: (text) => (parseDecimal(text ?? '') ?? 0) > 0
              ? null
              : localizations.pleaseEnterValidGlucose,
        ),
        DropdownButtonFormField<ReadingType>(
          initialValue: _type,
          isExpanded: true,
          decoration: InputDecoration(labelText: localizations.readingType),
          items: [
            for (final type in ReadingType.values)
              DropdownMenuItem(
                value: type,
                child: Text(type.getLocalizedDisplayName(context)),
              ),
          ],
          onChanged: (value) => _type = value!,
        ),
        DateTimeField(
          value: _timestamp,
          onChanged: (value) => setState(() => _timestamp = value),
        ),
        TextFormField(
          controller: _notes,
          decoration: InputDecoration(
            labelText: localizations.notesOptional,
            hintText: localizations.additionalNotes,
          ),
          maxLines: 2,
        ),
      ],
    );
  }
}
