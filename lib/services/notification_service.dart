import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../models/medication.dart';
import '../models/medication_reminder.dart';

/// Abstraction so reminder scheduling can be replaced with a fake in tests.
abstract class NotificationScheduler {
  Future<void> initialize();
  Future<bool> hasPermission();
  Future<bool> requestPermissions();
  Future<void> rescheduleAll(
    List<MedicationReminder> reminders,
    List<Medication> medications,
  );
}

class LocalNotificationService implements NotificationScheduler {
  LocalNotificationService._();

  static final LocalNotificationService instance = LocalNotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  static const String _channelId = 'medication_reminders';

  @override
  Future<void> initialize() async {
    if (_initialized || kIsWeb) return;
    if (defaultTargetPlatform == TargetPlatform.windows) {
      _initialized = true;
      return;
    }

    try {
      tz_data.initializeTimeZones();
      try {
        final timezoneInfo = await FlutterTimezone.getLocalTimezone();
        tz.setLocalLocation(tz.getLocation(timezoneInfo.identifier));
      } catch (_) {
        tz.setLocalLocation(tz.UTC);
      }

      const initializationSettings = InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
        macOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
        linux: LinuxInitializationSettings(
          defaultActionName: 'Open MyVytals',
        ),
      );

      await _plugin.initialize(settings: initializationSettings);

      _initialized = true;
    } catch (error) {
      debugPrint('Notification initialization failed: $error');
    }
  }

  @override
  Future<bool> hasPermission() async {
    if (kIsWeb || defaultTargetPlatform == TargetPlatform.windows) {
      return false;
    }
    if (!_initialized) await initialize();

    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        final android = _plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
        return await android?.areNotificationsEnabled() ?? false;
      }
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        final ios = _plugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();
        final options = await ios?.checkPermissions();
        return options?.isEnabled ?? false;
      }
      if (defaultTargetPlatform == TargetPlatform.macOS) {
        final macos = _plugin.resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin>();
        final options = await macos?.checkPermissions();
        return options?.isEnabled ?? false;
      }
    } catch (error) {
      debugPrint('Notification permission check failed: $error');
    }
    return false;
  }

  @override
  Future<bool> requestPermissions() async {
    if (kIsWeb || defaultTargetPlatform == TargetPlatform.windows) {
      return false;
    }
    if (!_initialized) await initialize();

    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        final android = _plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
        return await android?.requestNotificationsPermission() ?? false;
      }
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        final ios = _plugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();
        return await ios?.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            false;
      }
      if (defaultTargetPlatform == TargetPlatform.macOS) {
        final macos = _plugin.resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin>();
        return await macos?.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            false;
      }
    } catch (error) {
      debugPrint('Notification permission request failed: $error');
    }
    return false;
  }

  @override
  Future<void> rescheduleAll(
    List<MedicationReminder> reminders,
    List<Medication> medications,
  ) async {
    if (kIsWeb || defaultTargetPlatform == TargetPlatform.windows) return;
    if (!_initialized) await initialize();
    if (!_initialized) return;

    final medicationById = {
      for (final medication in medications)
        if (medication.id != null && medication.isActive)
          medication.id!: medication,
    };
    try {
      final l10n = await _localizations();
      await _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(
            AndroidNotificationChannel(
              _channelId,
              l10n.notificationChannelName,
              description: l10n.notificationChannelDescription,
              importance: Importance.high,
            ),
          );
      await _plugin.cancelAll();
      for (final reminder in reminders) {
        final medication = medicationById[reminder.medicationId];
        if (medication == null || !reminder.enabled) continue;

        await _plugin.zonedSchedule(
          id: reminder.id ?? _fallbackNotificationId(reminder),
          scheduledDate: _nextInstanceOf(reminder.hour, reminder.minute),
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              _channelId,
              l10n.notificationChannelName,
              channelDescription: l10n.notificationChannelDescription,
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: const DarwinNotificationDetails(),
            macOS: const DarwinNotificationDetails(),
          ),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          title: l10n.notificationReminderTitle,
          body: l10n.notificationReminderBody(
            medication.name,
            medication.dosage,
          ),
          matchDateTimeComponents: DateTimeComponents.time,
        );
      }
    } catch (error) {
      debugPrint('Failed to schedule medication reminders: $error');
    }
  }

  int _fallbackNotificationId(MedicationReminder reminder) {
    return Object.hash(reminder.medicationId, reminder.hour, reminder.minute) &
        0x7fffffff;
  }

  tz.TZDateTime _nextInstanceOf(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  Future<AppLocalizations> _localizations() async {
    final locale = WidgetsBinding.instance.platformDispatcher.locale;
    final supportedLocale =
        locale.languageCode == 'el' ? const Locale('el') : const Locale('en');
    return AppLocalizations.delegate.load(supportedLocale);
  }
}
