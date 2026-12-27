import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:med_tracker/main.dart';
import 'package:med_tracker/models/medication.dart';
import 'package:med_tracker/models/medication_reminder.dart';
import 'package:med_tracker/services/database_service.dart';
import 'package:med_tracker/services/notification_service.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class FakeNotificationScheduler implements NotificationScheduler {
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

void main() {
  setUpAll(() {
    sqfliteFfiInit();
  });

  setUp(() async {
    await DatabaseService.resetForTesting();
    DatabaseService.configureForTesting(
      databasePath: inMemoryDatabasePath,
      databaseFactory: databaseFactoryFfi,
    );
  });

  testWidgets('main navigation renders the five app sections',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MyApp(notificationScheduler: FakeNotificationScheduler()),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NavigationDestination), findsNWidgets(5));
    for (final label in ['Home', 'Meds', 'Health', 'Charts', 'Export']) {
      expect(find.widgetWithText(NavigationDestination, label), findsOneWidget);
    }
  });
}
