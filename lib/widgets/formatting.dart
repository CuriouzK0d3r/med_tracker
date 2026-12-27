import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:med_tracker/l10n/app_localizations.dart';

String formatDateTime(BuildContext context, DateTime time) {
  final locale = AppLocalizations.of(context)!.localeName;
  return DateFormat.yMMMd(locale).add_jm().format(time);
}

String formatShortDate(BuildContext context, DateTime time) {
  return DateFormat.Md(AppLocalizations.of(context)!.localeName).format(time);
}

/// A number for an editable field: no trailing ".0".
String formatInput(double value) => value == value.roundToDouble()
    ? value.toStringAsFixed(0)
    : value.toStringAsFixed(1);

/// Parses user input, accepting a decimal comma.
double? parseDecimal(String text) =>
    double.tryParse(text.trim().replaceAll(',', '.'));
