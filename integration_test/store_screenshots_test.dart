// Captures store phone screenshots. Run with `flutter drive`
// (see test_driver/integration_test.dart). Seeds demo data first.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:med_tracker/main.dart';
import 'package:med_tracker/models/blood_pressure_reading.dart';
import 'package:med_tracker/models/blood_sugar_reading.dart';
import 'package:med_tracker/models/medication.dart';
import 'package:med_tracker/models/medication_reminder.dart';
import 'package:med_tracker/models/weight_reading.dart';
import 'package:med_tracker/services/database_service.dart';
import 'package:med_tracker/services/notification_service.dart';

class _Notifications implements NotificationScheduler {
  @override
  Future<void> initialize() async {}
  @override
  Future<bool> hasPermission() async => true;
  @override
  Future<bool> requestPermissions() async => true;
  @override
  Future<void> rescheduleAll(
    List<MedicationReminder> reminders,
    List<Medication> medications,
  ) async {}
}

Future<void> _seed() async {
  final db = DatabaseService();
  final now = DateTime.now();
  for (var d = 0; d < 7; d++) {
    final day = now.subtract(Duration(days: d));
    await db.insertBloodSugarReading(BloodSugarReading(
      glucose: 96 + (d * 13) % 60,
      type: ReadingType.fasting,
      timestamp: DateTime(day.year, day.month, day.day, 7, 30),
    ));
    await db.insertBloodSugarReading(BloodSugarReading(
      glucose: 130 + (d * 17) % 70,
      type: ReadingType.afterMeal,
      timestamp: DateTime(day.year, day.month, day.day, 14, 10),
    ));
    await db.insertBloodPressureReading(BloodPressureReading(
      systolic: 118 + (d * 5) % 20,
      diastolic: 76 + (d * 3) % 10,
      heartRate: 68 + d,
      context: PressureContext.morning,
      timestamp: DateTime(day.year, day.month, day.day, 8, 0),
    ));
    await db.insertWeightReading(WeightReading(
      weight: 81.0 + d * 0.2,
      unit: WeightUnit.kg,
      timestamp: DateTime(day.year, day.month, day.day, 7, 0),
    ));
  }
  final id = await db.insertMedication(Medication(
    name: 'Metformin',
    dosage: '500 mg',
    frequency: 'Twice daily',
    createdAt: now,
  ));
  await db.replaceMedicationReminders(id, [
    MedicationReminder(medicationId: id, hour: 8, minute: 0),
    MedicationReminder(medicationId: id, hour: 20, minute: 0),
  ]);
  final id2 = await db.insertMedication(Medication(
    name: 'Lisinopril',
    dosage: '10 mg',
    frequency: 'Once daily',
    createdAt: now,
  ));
  await db.replaceMedicationReminders(id2, [
    MedicationReminder(medicationId: id2, hour: 9, minute: 0),
  ]);
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 150)),
    );
    await tester.pumpAndSettle();
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('capture store screenshots', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('en')];
    await tester.runAsync(() async {
      await DatabaseService.resetForTesting();
      await _seed();
    });

    await tester.pumpWidget(MyApp(notificationScheduler: _Notifications()));
    await _settle(tester);

    final binding = IntegrationTestWidgetsFlutterBinding.instance;
    await binding.convertFlutterSurfaceToImage();

    Future<void> shot(String name, int tab) async {
      await tester.tap(find.byType(NavigationDestination).at(tab));
      await _settle(tester);
      await binding.takeScreenshot(name);
    }

    await shot('01_home', 0);
    await shot('02_medications', 1);
    await shot('03_health', 2);
    await shot('04_charts', 3);
    await shot('05_export', 4);
  });
}
