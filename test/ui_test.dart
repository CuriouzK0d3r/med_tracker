import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:med_tracker/main.dart';
import 'package:med_tracker/models/blood_pressure_reading.dart';
import 'package:med_tracker/models/blood_sugar_reading.dart';
import 'package:med_tracker/models/medication.dart';
import 'package:med_tracker/models/medication_reminder.dart';
import 'package:med_tracker/models/weight_reading.dart';
import 'package:med_tracker/services/database_service.dart';
import 'package:med_tracker/services/notification_service.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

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
  final time = now.subtract(const Duration(hours: 1));
  await db.insertBloodSugarReading(BloodSugarReading(
    glucose: 205,
    type: ReadingType.beforeMeal,
    timestamp: time,
    notes: 'After a walk',
  ));
  await db.insertBloodPressureReading(BloodPressureReading(
    systolic: 185,
    diastolic: 122,
    heartRate: 110,
    context: PressureContext.afterMedication,
    timestamp: time,
  ));
  await db.insertWeightReading(WeightReading(
    weight: 180.5,
    unit: WeightUnit.lbs,
    bodyFatPercentage: 21.5,
    muscleMass: 120.3,
    timestamp: time,
  ));
  final id = await db.insertMedication(Medication(
    name: 'Metformin Extended Release',
    dosage: '500 mg',
    frequency: 'Twice daily',
    createdAt: now,
  ));
  await db.replaceMedicationReminders(
    id,
    [MedicationReminder(medicationId: id, hour: 8, minute: 0)],
  );
}

/// Lets the in-memory database and the following animations finish.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
  }
}

Future<void> _start(WidgetTester tester, {String language = 'en'}) async {
  tester.platformDispatcher.localesTestValue = [Locale(language)];
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  await tester.runAsync(() async {
    await DatabaseService.resetForTesting();
    DatabaseService.configureForTesting(
      databasePath: inMemoryDatabasePath,
      databaseFactory: databaseFactoryFfiNoIsolate,
    );
    await _seed();
  });
  await tester.pumpWidget(MyApp(notificationScheduler: _Notifications()));
  await _settle(tester);
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.tap(finder);
  await _settle(tester);
}

Finder _navigation(int index) => find.byType(NavigationDestination).at(index);

Finder _metric(IconData icon) =>
    find.descendant(of: find.byType(TabBar), matching: find.byIcon(icon));

void main() {
  setUpAll(sqfliteFfiInit);

  testWidgets('invalid input shows an inline error and keeps the dialog open',
      (tester) async {
    await _start(tester);
    await _tap(tester, _navigation(2));
    await _tap(tester, find.byType(FloatingActionButton));
    await _tap(tester, find.widgetWithText(ElevatedButton, 'Add'));

    expect(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.textContaining('valid'),
      ),
      findsOneWidget,
    );
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('clearing an optional field on edit is saved', (tester) async {
    await _start(tester);
    await _tap(tester, _navigation(2));
    await _tap(tester, find.byIcon(Icons.more_vert));
    await _tap(tester, find.text('Edit'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'After a walk'),
      '',
    );
    await _tap(tester, find.widgetWithText(ElevatedButton, 'Save'));

    expect(find.byType(AlertDialog), findsNothing);
    final readings = await tester.runAsync(
      () => DatabaseService().getBloodSugarReadings(),
    );
    expect(readings!.single.notes, isNull);
  });

  testWidgets('deleting the only reading still confirms it', (tester) async {
    await _start(tester);
    await _tap(tester, _navigation(2));
    await _tap(tester, find.byIcon(Icons.more_vert));
    await _tap(tester, find.text('Delete'));
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('narrow Greek screens with large text do not overflow',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.view.reset);

    // Any overflow is reported as a test failure.
    await _start(tester, language: 'el');
    for (var page = 1; page < 5; page++) {
      await _tap(tester, _navigation(page));
      final adds = page == 1 || page == 2;
      for (final icon in [
        Icons.water_drop_rounded,
        Icons.favorite_rounded,
        Icons.monitor_weight_rounded,
      ]) {
        final hasMetrics = page == 2 || page == 3;
        if (hasMetrics) await _tap(tester, _metric(icon));
        if (adds) {
          await _tap(tester, find.byType(FloatingActionButton));
          expect(find.byType(AlertDialog), findsOneWidget);
          await tester.tapAt(const Offset(4, 4));
          await _settle(tester);
          expect(find.byType(AlertDialog), findsNothing);
        }
        final scrollable = find.byType(Scrollable).hitTestable();
        if (scrollable.evaluate().isNotEmpty) {
          await tester.drag(scrollable.last, const Offset(0, -2000));
          await _settle(tester);
        }
        if (!hasMetrics) break;
      }
    }
  });
}
