import 'package:flutter/foundation.dart';
import '../models/blood_pressure_reading.dart';
import '../services/database_service.dart';

class BloodPressureProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  List<BloodPressureReading> _readings = [];

  List<BloodPressureReading> get readings => _readings;

  Future<void> loadReadings({DateTime? startDate, DateTime? endDate}) async {
    _readings = await _databaseService.getBloodPressureReadings(
      startDate: startDate,
      endDate: endDate,
    );
    notifyListeners();
  }

  Future<void> addReading(BloodPressureReading reading) async {
    await _databaseService.insertBloodPressureReading(reading);
    await loadReadings();
  }

  Future<void> updateReading(BloodPressureReading reading) async {
    await _databaseService.updateBloodPressureReading(reading);
    await loadReadings();
  }

  Future<void> deleteReading(int id) async {
    await _databaseService.deleteBloodPressureReading(id);
    await loadReadings();
  }

  List<BloodPressureReading> getReadingsForLast7Days() {
    final now = DateTime.now();
    final sevenDaysAgo = now.subtract(const Duration(days: 7));
    
    return _readings.where((reading) {
      return reading.timestamp.isAfter(sevenDaysAgo) &&
             reading.timestamp.isBefore(now.add(const Duration(days: 1)));
    }).toList();
  }

  Map<String, double>? getAverageBloodPressure({int days = 7}) {
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: days));
    
    final recentReadings = _readings.where((reading) {
      return reading.timestamp.isAfter(startDate);
    }).toList();

    if (recentReadings.isEmpty) return null;

    final avgSystolic = recentReadings.fold<double>(
      0,
      (sum, reading) => sum + reading.systolic,
    ) / recentReadings.length;

    final avgDiastolic = recentReadings.fold<double>(
      0,
      (sum, reading) => sum + reading.diastolic,
    ) / recentReadings.length;

    return {
      'systolic': avgSystolic,
      'diastolic': avgDiastolic,
    };
  }

  double? getAverageHeartRate({int days = 7}) {
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: days));
    
    final recentReadings = _readings.where((reading) {
      return reading.timestamp.isAfter(startDate) && reading.heartRate != null;
    }).toList();

    if (recentReadings.isEmpty) return null;

    final sum = recentReadings.fold<double>(
      0,
      (sum, reading) => sum + (reading.heartRate ?? 0),
    );

    return sum / recentReadings.length;
  }
}
