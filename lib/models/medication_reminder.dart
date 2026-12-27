/// A daily reminder time for a medication.
class MedicationReminder {
  final int? id;
  final int medicationId;
  final int hour;
  final int minute;
  final bool enabled;

  MedicationReminder({
    this.id,
    required this.medicationId,
    required this.hour,
    required this.minute,
    this.enabled = true,
  })  : assert(hour >= 0 && hour < 24),
        assert(minute >= 0 && minute < 60);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'medication_id': medicationId,
      'hour': hour,
      'minute': minute,
      'enabled': enabled ? 1 : 0,
    };
  }

  factory MedicationReminder.fromMap(Map<String, dynamic> map) {
    return MedicationReminder(
      id: map['id'] as int?,
      medicationId: map['medication_id'] as int,
      hour: map['hour'] as int,
      minute: map['minute'] as int,
      enabled: map['enabled'] == 1,
    );
  }

  MedicationReminder copyWith({
    int? id,
    int? medicationId,
    int? hour,
    int? minute,
    bool? enabled,
  }) {
    return MedicationReminder(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      enabled: enabled ?? this.enabled,
    );
  }

  /// Time formatted as HH:mm, suitable for storage-independent display.
  String get timeText =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
}
