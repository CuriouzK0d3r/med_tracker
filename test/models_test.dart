import 'package:flutter_test/flutter_test.dart';
import 'package:med_tracker/models/blood_pressure_reading.dart';
import 'package:med_tracker/models/blood_sugar_reading.dart';
import 'package:med_tracker/models/medication.dart';
import 'package:med_tracker/models/medication_dose.dart';
import 'package:med_tracker/models/medication_reminder.dart';
import 'package:med_tracker/models/weight_reading.dart';

void main() {
  group('BloodPressureReading', () {
    BloodPressureReading reading(int systolic, int diastolic) {
      return BloodPressureReading(
        systolic: systolic,
        diastolic: diastolic,
        timestamp: DateTime(2026, 1, 1),
        context: PressureContext.resting,
      );
    }

    test('classifies readings using AHA categories', () {
      expect(reading(110, 70).category, BloodPressureCategory.normal);
      expect(reading(125, 75).category, BloodPressureCategory.elevated);
      expect(reading(135, 85).category, BloodPressureCategory.stage1High);
      expect(reading(145, 95).category, BloodPressureCategory.stage2High);
    });

    test('crisis takes precedence over stage 2', () {
      expect(reading(185, 125).category, BloodPressureCategory.crisis);
      expect(reading(190, 80).category, BloodPressureCategory.crisis);
      expect(reading(130, 125).category, BloodPressureCategory.crisis);
    });

    test('round-trips through map', () {
      final original = reading(128, 82).copyWith(
        id: 4,
        heartRate: 70,
        notes: 'After coffee',
      );
      final restored = BloodPressureReading.fromMap(original.toMap());
      expect(restored.id, 4);
      expect(restored.systolic, 128);
      expect(restored.diastolic, 82);
      expect(restored.heartRate, 70);
      expect(restored.notes, 'After coffee');
      expect(restored.context, PressureContext.resting);
    });
  });

  group('BloodSugarReading', () {
    test('round-trips through map', () {
      final original = BloodSugarReading(
        id: 2,
        glucose: 105.5,
        timestamp: DateTime(2026, 2, 3, 8, 30),
        notes: 'Fasting',
        type: ReadingType.fasting,
      );
      final restored = BloodSugarReading.fromMap(original.toMap());
      expect(restored.id, 2);
      expect(restored.glucose, 105.5);
      expect(restored.timestamp, original.timestamp);
      expect(restored.type, ReadingType.fasting);
    });
  });

  group('WeightReading', () {
    test('converts pounds to kilograms and back', () {
      final pounds = WeightReading(
        weight: 220.462,
        unit: WeightUnit.lbs,
        timestamp: DateTime(2026, 1, 1),
      );
      expect(pounds.weightInKg, closeTo(100, 0.01));
      expect(pounds.weightInLbs, closeTo(220.462, 0.001));
    });

    test('round-trips optional body metrics', () {
      final original = WeightReading(
        id: 3,
        weight: 80.2,
        unit: WeightUnit.kg,
        timestamp: DateTime(2026, 1, 2),
        bodyFatPercentage: 21.5,
        muscleMass: 35.1,
      );
      final restored = WeightReading.fromMap(original.toMap());
      expect(restored.bodyFatPercentage, 21.5);
      expect(restored.muscleMass, 35.1);
      expect(restored.weightText, '80.2 kg');
    });
  });

  group('Medication', () {
    test('round-trips and preserves active state', () {
      final original = Medication(
        id: 1,
        name: 'Metformin',
        dosage: '500mg',
        frequency: 'Twice daily',
        notes: 'With food',
        createdAt: DateTime(2026, 1, 1),
      );
      final restored = Medication.fromMap(original.toMap());
      expect(restored.name, 'Metformin');
      expect(restored.isActive, isTrue);
      expect(restored.copyWith(isActive: false).isActive, isFalse);
    });
  });

  group('MedicationReminder', () {
    test('formats time and round-trips through map', () {
      final reminder = MedicationReminder(
        id: 7,
        medicationId: 2,
        hour: 8,
        minute: 5,
      );
      expect(reminder.timeText, '08:05');
      final restored = MedicationReminder.fromMap(reminder.toMap());
      expect(restored.id, 7);
      expect(restored.medicationId, 2);
      expect(restored.hour, 8);
      expect(restored.minute, 5);
      expect(restored.enabled, isTrue);
    });
  });

  group('MedicationDose', () {
    test('round-trips taken state and timestamps', () {
      final takenAt = DateTime(2026, 1, 1, 8, 2);
      final dose = MedicationDose(
        id: 1,
        medicationId: 2,
        scheduledTime: DateTime(2026, 1, 1, 8),
        takenTime: takenAt,
        isTaken: true,
      );
      final restored = MedicationDose.fromMap(dose.toMap());
      expect(restored.isTaken, isTrue);
      expect(restored.takenTime, takenAt);
    });
  });
}
