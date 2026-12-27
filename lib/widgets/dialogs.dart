import 'package:flutter/material.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import 'formatting.dart';

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

/// An add/edit dialog that validates its fields in place.
///
/// [onSubmit] returns false to keep the dialog open; otherwise the dialog
/// closes and [successMessage] is shown.
class FormDialog extends StatefulWidget {
  const FormDialog({
    super.key,
    required this.title,
    required this.submitLabel,
    required this.successMessage,
    required this.onSubmit,
    required this.children,
  });

  final String title;
  final String submitLabel;
  final String successMessage;
  final Future<bool> Function() onSubmit;
  final List<Widget> children;

  @override
  State<FormDialog> createState() => _FormDialogState();
}

class _FormDialogState extends State<FormDialog> {
  final _formKey = GlobalKey<FormState>();
  bool _saving = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    var saved = false;
    try {
      saved = await widget.onSubmit();
    } finally {
      if (mounted && !saved) setState(() => _saving = false);
    }
    if (!saved || !mounted) return;
    showMessage(context, widget.successMessage);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (index, child) in widget.children.indexed) ...[
                if (index > 0) const SizedBox(height: 16),
                child,
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(AppLocalizations.of(context)!.cancel),
        ),
        ElevatedButton(
          onPressed: _saving ? null : _submit,
          child: Text(widget.submitLabel),
        ),
      ],
    );
  }
}

/// A tappable field that picks a date, then a time.
class DateTimeField extends StatelessWidget {
  const DateTimeField({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final DateTime value;
  final ValueChanged<DateTime> onChanged;

  Future<void> _pick(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: value,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (date == null || !context.mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(value),
    );
    if (time == null) return;
    onChanged(
      DateTime(date.year, date.month, date.day, time.hour, time.minute),
    );
  }

  @override
  Widget build(BuildContext context) {
    // The localized label ends with a colon meant for inline use.
    final label = AppLocalizations.of(context)!
        .dateAndTime
        .replaceFirst(RegExp(r':\s*$'), '');
    return InkWell(
      onTap: () => _pick(context),
      borderRadius: BorderRadius.circular(14),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: const Icon(Icons.event_outlined),
        ),
        child: Text(formatDateTime(context, value)),
      ),
    );
  }
}

Future<void> showDeleteConfirmation(
  BuildContext context, {
  required String title,
  required String message,
  required String deletedMessage,
  required Future<void> Function() onDelete,
}) async {
  final localizations = AppLocalizations.of(context)!;
  // Looked up now: deleting the last row disposes the caller's context.
  final messenger = ScaffoldMessenger.of(context);
  final colors = Theme.of(context).colorScheme;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(localizations.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: FilledButton.styleFrom(
            backgroundColor: colors.error,
            foregroundColor: colors.onError,
          ),
          child: Text(localizations.delete),
        ),
      ],
    ),
  );
  if (confirmed != true) return;
  await onDelete();
  messenger.showSnackBar(
    SnackBar(
      content: Text(deletedMessage, style: TextStyle(color: colors.onError)),
      backgroundColor: colors.error,
    ),
  );
}
