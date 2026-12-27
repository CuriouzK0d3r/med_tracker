import 'package:flutter/material.dart';
import 'package:med_tracker/l10n/app_localizations.dart';

class BloodSugarReading {
  final int? id;
  final double glucose;
  final DateTime timestamp;
  final String? notes;
  final ReadingType type; // before_meal, after_meal, fasting, bedtime

  BloodSugarReading({
    this.id,
    required this.glucose,
    required this.timestamp,
    this.notes,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'glucose': glucose,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'notes': notes,
      'type': type.toString().split('.').last,
    };
  }

  factory BloodSugarReading.fromMap(Map<String, dynamic> map) {
    return BloodSugarReading(
      id: map['id'],
      glucose: map['glucose'].toDouble(),
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
      notes: map['notes'],
      type: ReadingType.values.firstWhere(
        (e) => e.toString().split('.').last == map['type'],
      ),
    );
  }

  BloodSugarReading copyWith({
    int? id,
    double? glucose,
    DateTime? timestamp,
    String? notes,
    ReadingType? type,
  }) {
    return BloodSugarReading(
      id: id ?? this.id,
      glucose: glucose ?? this.glucose,
      timestamp: timestamp ?? this.timestamp,
      notes: notes ?? this.notes,
      type: type ?? this.type,
    );
  }
}

enum ReadingType {
  fasting,
  beforeMeal,
  afterMeal,
  bedtime,
  random,
}

extension ReadingTypeExtension on ReadingType {
  String get displayName {
    switch (this) {
      case ReadingType.fasting:
        return 'Fasting';
      case ReadingType.beforeMeal:
        return 'Before Meal';
      case ReadingType.afterMeal:
        return 'After Meal';
      case ReadingType.bedtime:
        return 'Bedtime';
      case ReadingType.random:
        return 'Random';
    }
  }

  String getLocalizedDisplayName(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    switch (this) {
      case ReadingType.fasting:
        return localizations.fasting;
      case ReadingType.beforeMeal:
        return localizations.beforeMeal;
      case ReadingType.afterMeal:
        return localizations.afterMeal;
      case ReadingType.bedtime:
        return localizations.bedtime;
      case ReadingType.random:
        return localizations.random;
    }
  }

  String get shortName {
    switch (this) {
      case ReadingType.fasting:
        return 'Fast';
      case ReadingType.beforeMeal:
        return 'Pre';
      case ReadingType.afterMeal:
        return 'Post';
      case ReadingType.bedtime:
        return 'Bed';
      case ReadingType.random:
        return 'Rand';
    }
  }
}
