import 'package:flutter/foundation.dart';
import '../models/blood_sugar_reading.dart';
import '../services/database_service.dart';

class BloodSugarProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  List<BloodSugarReading> _readings = [];

  List<BloodSugarReading> get readings => _readings;

  Future<void> loadReadings({DateTime? startDate, DateTime? endDate}) async {
    _readings = await _databaseService.getBloodSugarReadings(
      startDate: startDate,
      endDate: endDate,
    );
    notifyListeners();
  }

  Future<void> addReading(BloodSugarReading reading) async {
    await _databaseService.insertBloodSugarReading(reading);
    await loadReadings();
  }

  Future<void> updateReading(BloodSugarReading reading) async {
    await _databaseService.updateBloodSugarReading(reading);
    await loadReadings();
  }

  Future<void> deleteReading(int id) async {
    await _databaseService.deleteBloodSugarReading(id);
    await loadReadings();
  }

  List<BloodSugarReading> getReadingsForLast7Days() {
    final now = DateTime.now();
    final sevenDaysAgo = now.subtract(const Duration(days: 7));
    
    return _readings.where((reading) {
      return reading.timestamp.isAfter(sevenDaysAgo) &&
             reading.timestamp.isBefore(now.add(const Duration(days: 1)));
    }).toList();
  }

  double? getAverageGlucose({int days = 7}) {
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: days));
    
    final recentReadings = _readings.where((reading) {
      return reading.timestamp.isAfter(startDate);
    }).toList();

    if (recentReadings.isEmpty) return null;

    final sum = recentReadings.fold<double>(
      0,
      (sum, reading) => sum + reading.glucose,
    );

    return sum / recentReadings.length;
  }
}
