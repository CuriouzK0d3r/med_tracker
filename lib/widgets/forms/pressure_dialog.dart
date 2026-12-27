import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../../models/blood_pressure_reading.dart';
import '../../services/blood_pressure_provider.dart';
import '../dialogs.dart';

Future<void> showPressureDialog(
  BuildContext context, [
  BloodPressureReading? reading,
]) {
  return showDialog(
    context: context,
    builder: (context) => _PressureDialog(reading: reading),
  );
}

class _PressureDialog extends StatefulWidget {
  const _PressureDialog({this.reading});

  final BloodPressureReading? reading;

  @override
  State<_PressureDialog> createState() => _PressureDialogState();
}

class _PressureDialogState extends State<_PressureDialog> {
  late final _systolic = TextEditingController(
    text: widget.reading?.systolic.toString() ?? '',
  );
  late final _diastolic = TextEditingController(
    text: widget.reading?.diastolic.toString() ?? '',
  );
  late final _heartRate = TextEditingController(
    text: widget.reading?.heartRate?.toString() ?? '',
  );
  late final _notes = TextEditingController(text: widget.reading?.notes ?? '');
  late DateTime _timestamp = widget.reading?.timestamp ?? DateTime.now();
  late PressureContext _context =
      widget.reading?.context ?? PressureContext.resting;

  @override
  void dispose() {
    _systolic.dispose();
    _diastolic.dispose();
    _heartRate.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<bool> _save() async {
    final provider = context.read<BloodPressureProvider>();
    final reading = BloodPressureReading(
      id: widget.reading?.id,
      systolic: int.parse(_systolic.text.trim()),
      diastolic: int.parse(_diastolic.text.trim()),
      heartRate: int.tryParse(_heartRate.text.trim()),
      context: _context,
      timestamp: _timestamp,
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
    );
    widget.reading == null
        ? await provider.addReading(reading)
        : await provider.updateReading(reading);
    return true;
  }

  Widget _pressureField(
    TextEditingController controller,
    String label,
    String hint,
  ) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label, hintText: hint),
      keyboardType: TextInputType.number,
      validator: (text) => (int.tryParse(text?.trim() ?? '') ?? 0) > 0
          ? null
          : AppLocalizations.of(context)!.pleaseEnterValidBP,
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final isNew = widget.reading == null;

    return FormDialog(
      title: isNew
          ? localizations.addBloodPressureReading
          : localizations.editReading,
      submitLabel: isNew ? localizations.add : localizations.save,
      successMessage: isNew
          ? localizations.readingAddedSuccessfully
          : localizations.readingUpdatedSuccessfully,
      onSubmit: _save,
      children: [
        // Stacked: side by side, neither label fits on a phone.
        _pressureField(
          _systolic,
          localizations.systolicPressure,
          localizations.systolicHint,
        ),
        _pressureField(
          _diastolic,
          localizations.diastolicPressure,
          localizations.diastolicHint,
        ),
        TextFormField(
          controller: _heartRate,
          decoration: InputDecoration(
            labelText: localizations.heartRateOptional,
            hintText: localizations.heartRateHint,
          ),
          keyboardType: TextInputType.number,
          validator: (text) {
            final value = text?.trim() ?? '';
            return value.isEmpty || (int.tryParse(value) ?? 0) > 0
                ? null
                : localizations.invalidNumber;
          },
        ),
        DropdownButtonFormField<PressureContext>(
          initialValue: _context,
          isExpanded: true,
          decoration: InputDecoration(labelText: localizations.context),
          items: [
            for (final value in PressureContext.values)
              DropdownMenuItem(
                value: value,
                child: Text(value.getLocalizedDisplayName(context)),
              ),
          ],
          onChanged: (value) => _context = value!,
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
