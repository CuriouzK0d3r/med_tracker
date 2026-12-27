class MedicationDose {
  final int? id;
  final int medicationId;
  final DateTime scheduledTime;
  final DateTime? takenTime;
  final bool isTaken;
  final String? notes;

  MedicationDose({
    this.id,
    required this.medicationId,
    required this.scheduledTime,
    this.takenTime,
    this.isTaken = false,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'medication_id': medicationId,
      'scheduled_time': scheduledTime.millisecondsSinceEpoch,
      'taken_time': takenTime?.millisecondsSinceEpoch,
      'is_taken': isTaken ? 1 : 0,
      'notes': notes,
    };
  }

  factory MedicationDose.fromMap(Map<String, dynamic> map) {
    return MedicationDose(
      id: map['id'],
      medicationId: map['medication_id'],
      scheduledTime: DateTime.fromMillisecondsSinceEpoch(map['scheduled_time']),
      takenTime: map['taken_time'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['taken_time'])
          : null,
      isTaken: map['is_taken'] == 1,
      notes: map['notes'],
    );
  }

  MedicationDose copyWith({
    int? id,
    int? medicationId,
    DateTime? scheduledTime,
    DateTime? takenTime,
    bool? isTaken,
    String? notes,
  }) {
    return MedicationDose(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      takenTime: takenTime ?? this.takenTime,
      isTaken: isTaken ?? this.isTaken,
      notes: notes ?? this.notes,
    );
  }
}
