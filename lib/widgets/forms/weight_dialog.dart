import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../../models/weight_reading.dart';
import '../../services/weight_provider.dart';
import '../dialogs.dart';
import '../formatting.dart';

Future<void> showWeightDialog(BuildContext context, [WeightReading? reading]) {
  return showDialog(
    context: context,
    builder: (context) => _WeightDialog(reading: reading),
  );
}

class _WeightDialog extends StatefulWidget {
  const _WeightDialog({this.reading});

  final WeightReading? reading;

  @override
  State<_WeightDialog> createState() => _WeightDialogState();
}

class _WeightDialogState extends State<_WeightDialog> {
  late final _weight = _numberController(widget.reading?.weight);
  late final _bodyFat = _numberController(widget.reading?.bodyFatPercentage);
  late final _muscleMass = _numberController(widget.reading?.muscleMass);
  late final _notes = TextEditingController(text: widget.reading?.notes ?? '');
  late DateTime _timestamp = widget.reading?.timestamp ?? DateTime.now();
  late WeightUnit _unit = widget.reading?.unit ??
      context.read<WeightProvider>().getMostCommonUnit() ??
      WeightUnit.kg;

  static TextEditingController _numberController(double? value) =>
      TextEditingController(text: value == null ? '' : formatInput(value));

  @override
  void dispose() {
    _weight.dispose();
    _bodyFat.dispose();
    _muscleMass.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<bool> _save() async {
    final provider = context.read<WeightProvider>();
    final reading = WeightReading(
      id: widget.reading?.id,
      weight: parseDecimal(_weight.text)!,
      unit: _unit,
      bodyFatPercentage: parseDecimal(_bodyFat.text),
      muscleMass: parseDecimal(_muscleMass.text),
      timestamp: _timestamp,
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
    );
    widget.reading == null
        ? await provider.addReading(reading)
        : await provider.updateReading(reading);
    return true;
  }

  Widget _optionalNumberField(
    TextEditingController controller,
    String label,
    String hint,
  ) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label, hintText: hint),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      validator: (text) =>
          (text?.trim().isEmpty ?? true) || parseDecimal(text!) != null
              ? null
              : AppLocalizations.of(context)!.invalidNumber,
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final isNew = widget.reading == null;

    return FormDialog(
      title: isNew ? localizations.addWeightReading : localizations.editReading,
      submitLabel: isNew ? localizations.add : localizations.save,
      successMessage: isNew
          ? localizations.readingAddedSuccessfully
          : localizations.readingUpdatedSuccessfully,
      onSubmit: _save,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFormField(
                controller: _weight,
                decoration: InputDecoration(
                  labelText: localizations.weightValue,
                  hintText: localizations.weightHint,
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (text) => (parseDecimal(text ?? '') ?? 0) > 0
                    ? null
                    : localizations.pleaseEnterValidWeight,
              ),
            ),
            const SizedBox(width: 16),
            DropdownButton<WeightUnit>(
              value: _unit,
              items: [
                for (final unit in WeightUnit.values)
                  DropdownMenuItem(value: unit, child: Text(unit.displayName)),
              ],
              onChanged: (value) => setState(() => _unit = value!),
            ),
          ],
        ),
        _optionalNumberField(
          _bodyFat,
          localizations.bodyFatPercentage,
          localizations.bodyFatHint,
        ),
        _optionalNumberField(
          _muscleMass,
          '${localizations.muscleMass} (${_unit.displayName})',
          localizations.muscleMassHint,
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
