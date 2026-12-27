import 'package:flutter/material.dart';
import 'package:med_tracker/l10n/app_localizations.dart';

class BloodPressureReading {
  final int? id;
  final int systolic;
  final int diastolic;
  final int? heartRate;
  final DateTime timestamp;
  final String? notes;
  final PressureContext context; // resting, after_exercise, morning, evening

  BloodPressureReading({
    this.id,
    required this.systolic,
    required this.diastolic,
    this.heartRate,
    required this.timestamp,
    this.notes,
    required this.context,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'systolic': systolic,
      'diastolic': diastolic,
      'heart_rate': heartRate,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'notes': notes,
      'context': context.toString().split('.').last,
    };
  }

  factory BloodPressureReading.fromMap(Map<String, dynamic> map) {
    return BloodPressureReading(
      id: map['id'],
      systolic: map['systolic'],
      diastolic: map['diastolic'],
      heartRate: map['heart_rate'],
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
      notes: map['notes'],
      context: PressureContext.values.firstWhere(
        (e) => e.toString().split('.').last == map['context'],
      ),
    );
  }

  BloodPressureReading copyWith({
    int? id,
    int? systolic,
    int? diastolic,
    int? heartRate,
    DateTime? timestamp,
    String? notes,
    PressureContext? context,
  }) {
    return BloodPressureReading(
      id: id ?? this.id,
      systolic: systolic ?? this.systolic,
      diastolic: diastolic ?? this.diastolic,
      heartRate: heartRate ?? this.heartRate,
      timestamp: timestamp ?? this.timestamp,
      notes: notes ?? this.notes,
      context: context ?? this.context,
    );
  }

  String get pressureText => '$systolic/$diastolic mmHg';

  BloodPressureCategory get category {
    // Crisis must be checked first so it is not swallowed by Stage 2.
    if (systolic > 180 || diastolic > 120) return BloodPressureCategory.crisis;
    if (systolic >= 140 || diastolic >= 90) {
      return BloodPressureCategory.stage2High;
    }
    if (systolic >= 130 || diastolic >= 80) {
      return BloodPressureCategory.stage1High;
    }
    if (systolic >= 120) return BloodPressureCategory.elevated;
    return BloodPressureCategory.normal;
  }
}

enum BloodPressureCategory {
  normal,
  elevated,
  stage1High,
  stage2High,
  crisis,
}

extension BloodPressureCategoryExtension on BloodPressureCategory {
  String getLocalizedName(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    switch (this) {
      case BloodPressureCategory.normal:
        return localizations.bpCategoryNormal;
      case BloodPressureCategory.elevated:
        return localizations.bpCategoryElevated;
      case BloodPressureCategory.stage1High:
        return localizations.bpCategoryStage1High;
      case BloodPressureCategory.stage2High:
        return localizations.bpCategoryStage2High;
      case BloodPressureCategory.crisis:
        return localizations.bpCategoryCrisis;
    }
  }
}

enum PressureContext {
  resting,
  afterExercise,
  morning,
  evening,
  beforeMedication,
  afterMedication,
}

extension PressureContextExtension on PressureContext {
  String get displayName {
    switch (this) {
      case PressureContext.resting:
        return 'Resting';
      case PressureContext.afterExercise:
        return 'After Exercise';
      case PressureContext.morning:
        return 'Morning';
      case PressureContext.evening:
        return 'Evening';
      case PressureContext.beforeMedication:
        return 'Before Medication';
      case PressureContext.afterMedication:
        return 'After Medication';
    }
  }

  String get shortName {
    switch (this) {
      case PressureContext.resting:
        return 'Rest';
      case PressureContext.afterExercise:
        return 'Exercise';
      case PressureContext.morning:
        return 'AM';
      case PressureContext.evening:
        return 'PM';
      case PressureContext.beforeMedication:
        return 'Pre-Med';
      case PressureContext.afterMedication:
        return 'Post-Med';
    }
  }

  String getLocalizedDisplayName(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    switch (this) {
      case PressureContext.resting:
        return localizations.resting;
      case PressureContext.afterExercise:
        return localizations.afterExercise;
      case PressureContext.morning:
        return localizations.morning;
      case PressureContext.evening:
        return localizations.evening;
      case PressureContext.beforeMedication:
        return localizations.beforeMedication;
      case PressureContext.afterMedication:
        return localizations.afterMedication;
    }
  }

  String getLocalizedShortName(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    switch (this) {
      case PressureContext.resting:
        return localizations.restingShort;
      case PressureContext.afterExercise:
        return localizations.afterExerciseShort;
      case PressureContext.morning:
        return localizations.morningShort;
      case PressureContext.evening:
        return localizations.eveningShort;
      case PressureContext.beforeMedication:
        return localizations.beforeMedicationShort;
      case PressureContext.afterMedication:
        return localizations.afterMedicationShort;
    }
  }
}
