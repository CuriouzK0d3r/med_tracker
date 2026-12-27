import 'package:flutter/foundation.dart';
import '../models/medication.dart';
import '../models/medication_dose.dart';
import '../models/medication_reminder.dart';
import '../services/database_service.dart';
import '../services/notification_service.dart';

/// A reminder occurrence for the current day, optionally linked to a taken dose.
class ScheduledDose {
  final Medication medication;
  final MedicationReminder reminder;
  final DateTime scheduledTime;
  final MedicationDose? dose;

  const ScheduledDose({
    required this.medication,
    required this.reminder,
    required this.scheduledTime,
    this.dose,
  });

  bool get isTaken => dose?.isTaken ?? false;
}

class MedicationProvider with ChangeNotifier {
  final DatabaseService _databaseService;
  final NotificationScheduler _notifications;

  List<Medication> _medications = [];
  List<MedicationReminder> _reminders = [];
  List<MedicationDose> _todayDoses = [];
  bool _notificationsAuthorized = true;

  MedicationProvider({
    DatabaseService? databaseService,
    NotificationScheduler? notifications,
  })  : _databaseService = databaseService ?? DatabaseService(),
        _notifications = notifications ?? LocalNotificationService.instance;

  List<Medication> get medications => _medications;
  List<MedicationReminder> get reminders => _reminders;
  bool get notificationsAuthorized => _notificationsAuthorized;

  List<MedicationReminder> remindersFor(int medicationId) {
    return _reminders
        .where((reminder) => reminder.medicationId == medicationId)
        .toList();
  }

  Future<void> loadMedications() => _load(rescheduleNotifications: true);

  Future<void> _load({required bool rescheduleNotifications}) async {
    _medications = await _databaseService.getMedications();
    _reminders = await _databaseService.getMedicationReminders();
    _todayDoses = await _databaseService.getMedicationDoses(
      date: DateTime.now(),
    );
    _notificationsAuthorized = await _notifications.hasPermission();
    if (rescheduleNotifications) {
      await _notifications.rescheduleAll(_reminders, _medications);
    }
    notifyListeners();
  }

  Future<int> addMedication(Medication medication) async {
    final id = await _databaseService.insertMedication(medication);
    await _load(rescheduleNotifications: false);
    return id;
  }

  Future<void> updateMedication(Medication medication) async {
    await _databaseService.updateMedication(medication);
    await _load(rescheduleNotifications: true);
  }

  Future<void> deleteMedication(int id) async {
    await _databaseService.deleteMedication(id);
    await _load(rescheduleNotifications: true);
  }

  Future<void> saveReminders(
    int medicationId,
    List<MedicationReminder> reminders,
  ) async {
    if (reminders.any((reminder) => reminder.enabled)) {
      _notificationsAuthorized = await _notifications.requestPermissions();
    }
    await _databaseService.replaceMedicationReminders(medicationId, reminders);
    await _load(rescheduleNotifications: true);
  }

  List<ScheduledDose> getTodaysSchedule() {
    final now = DateTime.now();
    final medicationsById = {
      for (final medication in _medications)
        if (medication.id != null) medication.id!: medication,
    };

    final dosesBySchedule = <String, MedicationDose>{};
    for (final dose in _todayDoses) {
      final key = _doseKey(dose.medicationId, dose.scheduledTime);
      dosesBySchedule[key] = dose;
    }

    final schedule = <ScheduledDose>[];
    for (final reminder in _reminders) {
      final medication = medicationsById[reminder.medicationId];
      if (medication == null || !reminder.enabled) continue;

      final scheduledTime = DateTime(
        now.year,
        now.month,
        now.day,
        reminder.hour,
        reminder.minute,
      );
      schedule.add(
        ScheduledDose(
          medication: medication,
          reminder: reminder,
          scheduledTime: scheduledTime,
          dose: dosesBySchedule[_doseKey(medication.id!, scheduledTime)],
        ),
      );
    }

    schedule.sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));
    return schedule;
  }

  Future<void> markDoseTaken(ScheduledDose scheduledDose) async {
    final existingDose = scheduledDose.dose;
    if (existingDose?.id != null) {
      await _databaseService.updateMedicationDose(
        existingDose!.copyWith(
          isTaken: true,
          takenTime: DateTime.now(),
        ),
      );
    } else {
      await _databaseService.insertMedicationDose(
        MedicationDose(
          medicationId: scheduledDose.medication.id!,
          scheduledTime: scheduledDose.scheduledTime,
          takenTime: DateTime.now(),
          isTaken: true,
        ),
      );
    }
    await _load(rescheduleNotifications: false);
  }

  Future<void> undoDoseTaken(ScheduledDose scheduledDose) async {
    final doseId = scheduledDose.dose?.id;
    if (doseId != null) {
      await _databaseService.deleteMedicationDose(doseId);
      await _load(rescheduleNotifications: false);
    }
  }

  String _doseKey(int medicationId, DateTime scheduledTime) {
    return '${medicationId}_${scheduledTime.millisecondsSinceEpoch}';
  }
}
