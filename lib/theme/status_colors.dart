import 'package:flutter/material.dart';
import '../models/blood_pressure_reading.dart';

/// Severity of a health reading, shared by lists, summaries and charts.
enum HealthStatus {
  normal(Color(0xFF15803D), Color(0xFF4ADE80)),
  elevated(Color(0xFFA16207), Color(0xFFFACC15)),
  high(Color(0xFFC2410C), Color(0xFFFB923C)),
  veryHigh(Color(0xFFB91C1C), Color(0xFFF87171)),
  low(Color(0xFFB91C1C), Color(0xFFF87171)),
  critical(Color(0xFF7E22CE), Color(0xFFC084FC));

  const HealthStatus(this._light, this._dark);

  final Color _light;
  final Color _dark;

  /// The status color with enough contrast for the current brightness.
  Color color(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? _dark : _light;
}

HealthStatus glucoseStatus(double glucose) {
  if (glucose < 70) return HealthStatus.low;
  if (glucose > 180) return HealthStatus.high;
  return HealthStatus.normal;
}

HealthStatus categoryStatus(BloodPressureCategory category) {
  return switch (category) {
    BloodPressureCategory.normal => HealthStatus.normal,
    BloodPressureCategory.elevated => HealthStatus.elevated,
    BloodPressureCategory.stage1High => HealthStatus.high,
    BloodPressureCategory.stage2High => HealthStatus.veryHigh,
    BloodPressureCategory.crisis => HealthStatus.critical,
  };
}
