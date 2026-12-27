import 'package:flutter/material.dart';
import 'package:med_tracker/l10n/app_localizations.dart';

class WeightReading {
  final int? id;
  final double weight;
  final WeightUnit unit;
  final DateTime timestamp;
  final String? notes;
  final double? bodyFatPercentage;
  final double? muscleMass;

  WeightReading({
    this.id,
    required this.weight,
    required this.unit,
    required this.timestamp,
    this.notes,
    this.bodyFatPercentage,
    this.muscleMass,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'weight': weight,
      'unit': unit.toString().split('.').last,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'notes': notes,
      'body_fat_percentage': bodyFatPercentage,
      'muscle_mass': muscleMass,
    };
  }

  factory WeightReading.fromMap(Map<String, dynamic> map) {
    return WeightReading(
      id: map['id'],
      weight: map['weight'].toDouble(),
      unit: WeightUnit.values.firstWhere(
        (e) => e.toString().split('.').last == map['unit'],
      ),
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
      notes: map['notes'],
      bodyFatPercentage: map['body_fat_percentage']?.toDouble(),
      muscleMass: map['muscle_mass']?.toDouble(),
    );
  }

  WeightReading copyWith({
    int? id,
    double? weight,
    WeightUnit? unit,
    DateTime? timestamp,
    String? notes,
    double? bodyFatPercentage,
    double? muscleMass,
  }) {
    return WeightReading(
      id: id ?? this.id,
      weight: weight ?? this.weight,
      unit: unit ?? this.unit,
      timestamp: timestamp ?? this.timestamp,
      notes: notes ?? this.notes,
      bodyFatPercentage: bodyFatPercentage ?? this.bodyFatPercentage,
      muscleMass: muscleMass ?? this.muscleMass,
    );
  }

  String get weightText => '${weight.toStringAsFixed(1)} ${unit.displayName}';

  double get weightInKg {
    switch (unit) {
      case WeightUnit.kg:
        return weight;
      case WeightUnit.lbs:
        return weight * 0.453592;
    }
  }

  double get weightInLbs {
    switch (unit) {
      case WeightUnit.kg:
        return weight * 2.20462;
      case WeightUnit.lbs:
        return weight;
    }
  }
}

enum WeightUnit {
  kg,
  lbs,
}

extension WeightUnitExtension on WeightUnit {
  String get displayName {
    switch (this) {
      case WeightUnit.kg:
        return 'kg';
      case WeightUnit.lbs:
        return 'lbs';
    }
  }

  String get fullName {
    switch (this) {
      case WeightUnit.kg:
        return 'Kilograms';
      case WeightUnit.lbs:
        return 'Pounds';
    }
  }

  String getLocalizedFullName(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    switch (this) {
      case WeightUnit.kg:
        return localizations.kilograms;
      case WeightUnit.lbs:
        return localizations.pounds;
    }
  }
}
