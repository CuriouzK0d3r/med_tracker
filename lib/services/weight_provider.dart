import 'package:flutter/foundation.dart';
import '../models/weight_reading.dart';
import '../services/database_service.dart';

class WeightProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  List<WeightReading> _readings = [];

  List<WeightReading> get readings => _readings;

  Future<void> loadReadings({DateTime? startDate, DateTime? endDate}) async {
    _readings = await _databaseService.getWeightReadings(
      startDate: startDate,
      endDate: endDate,
    );
    notifyListeners();
  }

  Future<void> addReading(WeightReading reading) async {
    await _databaseService.insertWeightReading(reading);
    await loadReadings();
  }

  Future<void> updateReading(WeightReading reading) async {
    await _databaseService.updateWeightReading(reading);
    await loadReadings();
  }

  Future<void> deleteReading(int id) async {
    await _databaseService.deleteWeightReading(id);
    await loadReadings();
  }

  List<WeightReading> getReadingsForLast7Days() {
    final now = DateTime.now();
    final sevenDaysAgo = now.subtract(const Duration(days: 7));
    
    return _readings.where((reading) {
      return reading.timestamp.isAfter(sevenDaysAgo) &&
             reading.timestamp.isBefore(now.add(const Duration(days: 1)));
    }).toList();
  }

  double? getAverageWeight({int days = 7, WeightUnit? preferredUnit}) {
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: days));
    
    final recentReadings = _readings.where((reading) {
      return reading.timestamp.isAfter(startDate);
    }).toList();

    if (recentReadings.isEmpty) return null;

    // Convert all weights to kg for calculation
    final weightSum = recentReadings.fold<double>(
      0,
      (sum, reading) => sum + reading.weightInKg,
    );

    final avgWeightKg = weightSum / recentReadings.length;

    // Return in preferred unit or most common unit
    if (preferredUnit != null) {
      return preferredUnit == WeightUnit.kg ? avgWeightKg : avgWeightKg * 2.20462;
    }

    // Find most common unit
    final unitCounts = <WeightUnit, int>{};
    for (final reading in recentReadings) {
      unitCounts[reading.unit] = (unitCounts[reading.unit] ?? 0) + 1;
    }

    final mostCommonUnit = unitCounts.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;

    return mostCommonUnit == WeightUnit.kg ? avgWeightKg : avgWeightKg * 2.20462;
  }

  WeightUnit? getMostCommonUnit() {
    if (_readings.isEmpty) return null;

    final unitCounts = <WeightUnit, int>{};
    for (final reading in _readings) {
      unitCounts[reading.unit] = (unitCounts[reading.unit] ?? 0) + 1;
    }

    return unitCounts.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
  }

  double? getWeightChange({int days = 7}) {
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: days));
    
    final recentReadings = _readings.where((reading) {
      return reading.timestamp.isAfter(startDate);
    }).toList()..sort((a, b) => a.timestamp.compareTo(b.timestamp));

    if (recentReadings.length < 2) return null;

    final firstWeight = recentReadings.first.weightInKg;
    final lastWeight = recentReadings.last.weightInKg;

    return lastWeight - firstWeight;
  }
}
