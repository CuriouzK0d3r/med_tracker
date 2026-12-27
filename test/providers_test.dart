import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:med_tracker/models/medication.dart';
import 'package:med_tracker/models/medication_reminder.dart';
import 'package:med_tracker/models/weight_reading.dart';
import 'package:med_tracker/services/database_service.dart';
import 'package:med_tracker/services/medication_provider.dart';
import 'package:med_tracker/services/notification_service.dart';
import 'package:med_tracker/services/weight_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class FakeNotificationScheduler implements NotificationScheduler {
  bool permission = true;
  List<MedicationReminder> scheduledReminders = [];

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> hasPermission() async => permission;

  @override
  Future<bool> requestPermissions() async => permission;

  @override
  Future<void> rescheduleAll(
    List<MedicationReminder> reminders,
    List<Medication> medications,
  ) async {
    scheduledReminders = List.of(reminders);
  }
}

void main() {
  late DatabaseService databaseService;
  late FakeNotificationScheduler notifications;
  late MedicationProvider provider;

  setUpAll(() {
    sqfliteFfiInit();
  });

  setUp(() async {
    await DatabaseService.resetForTesting();
    DatabaseService.configureForTesting(
      databasePath: inMemoryDatabasePath,
      databaseFactory: databaseFactoryFfi,
    );
    databaseService = DatabaseService();
    notifications = FakeNotificationScheduler();
    provider = MedicationProvider(
      databaseService: databaseService,
      notifications: notifications,
    );
  });

  tearDown(() async {
    await DatabaseService.resetForTesting();
  });

  test('medication CRUD persists and soft-deletes records', () async {
    final id = await provider.addMedication(
      Medication(
        name: 'Metformin',
        dosage: '500mg',
        frequency: 'Twice daily',
        createdAt: DateTime(2026, 1, 1),
      ),
    );

    expect(id, greaterThan(0));
    expect(provider.medications, hasLength(1));

    final updated = provider.medications.first.copyWith(dosage: '850mg');
    await provider.updateMedication(updated);
    expect(provider.medications.first.dosage, '850mg');

    await provider.deleteMedication(id);
    expect(provider.medications, isEmpty);
  });

  test('reminders persist and drive today\'s schedule', () async {
    final medicationId = await provider.addMedication(
      Medication(
        name: 'Lisinopril',
        dosage: '10mg',
        frequency: 'Once daily',
        createdAt: DateTime(2026, 1, 1),
      ),
    );

    await provider.saveReminders(medicationId, [
      MedicationReminder(
        medicationId: medicationId,
        hour: 8,
        minute: 30,
      ),
      MedicationReminder(
        medicationId: medicationId,
        hour: 20,
        minute: 0,
      ),
    ]);

    expect(provider.remindersFor(medicationId), hasLength(2));
    expect(notifications.scheduledReminders, hasLength(2));

    final schedule = provider.getTodaysSchedule();
    expect(schedule, hasLength(2));
    expect(schedule.first.reminder.timeText, '08:30');
    expect(schedule.first.isTaken, isFalse);

    await provider.markDoseTaken(schedule.first);
    final afterTaken = provider.getTodaysSchedule();
    expect(afterTaken.first.isTaken, isTrue);

    await provider.undoDoseTaken(afterTaken.first);
    expect(provider.getTodaysSchedule().first.isTaken, isFalse);
  });

  test('disabled reminders do not appear in the schedule', () async {
    final medicationId = await provider.addMedication(
      Medication(
        name: 'Vitamin D',
        dosage: '1000 IU',
        frequency: 'Daily',
        createdAt: DateTime(2026, 1, 1),
      ),
    );
    await provider.saveReminders(medicationId, [
      MedicationReminder(
        medicationId: medicationId,
        hour: 9,
        minute: 0,
        enabled: false,
      ),
    ]);

    expect(provider.getTodaysSchedule(), isEmpty);
  });

  test('a version 2 database upgrades without losing medications', () async {
    final directory =
        await Directory.systemTemp.createTemp('med_tracker_migration_test');
    final databasePath = path.join(directory.path, 'old.db');

    final oldDatabase = await databaseFactoryFfi.openDatabase(
      databasePath,
      options: OpenDatabaseOptions(
        version: 2,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE medications(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              dosage TEXT NOT NULL,
              frequency TEXT NOT NULL,
              notes TEXT,
              created_at INTEGER NOT NULL,
              is_active INTEGER NOT NULL DEFAULT 1
            )
          ''');
        },
      ),
    );
    await oldDatabase.insert('medications', {
      'name': 'Existing medication',
      'dosage': '5mg',
      'frequency': 'Daily',
      'created_at': DateTime(2025, 1, 1).millisecondsSinceEpoch,
      'is_active': 1,
    });
    await oldDatabase.close();

    await DatabaseService.resetForTesting();
    DatabaseService.configureForTesting(
      databasePath: databasePath,
      databaseFactory: databaseFactoryFfi,
    );

    final upgraded = await DatabaseService().database;
    final medications = await upgraded.query('medications');
    expect(medications.single['name'], 'Existing medication');
    expect(await upgraded.query('medication_reminders'), isEmpty);

    await DatabaseService.resetForTesting();
    await directory.delete(recursive: true);
  });

  test('weight change is calculated in kilograms', () async {
    final weightProvider = WeightProvider();
    await weightProvider.addReading(
      WeightReading(
        weight: 80,
        unit: WeightUnit.kg,
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
      ),
    );
    await weightProvider.addReading(
      WeightReading(
        weight: 176.37,
        unit: WeightUnit.lbs,
        timestamp: DateTime.now(),
      ),
    );

    expect(weightProvider.getWeightChange(), closeTo(-0.0005, 0.01));
  });
}
