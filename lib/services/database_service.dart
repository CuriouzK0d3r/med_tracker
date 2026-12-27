import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/medication.dart';
import '../models/blood_sugar_reading.dart';
import '../models/medication_dose.dart';
import '../models/blood_pressure_reading.dart';
import '../models/weight_reading.dart';
import '../models/medication_reminder.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  /// Optional overrides used by tests to keep the production database intact.
  static String? _databasePathOverride;
  static DatabaseFactory? _databaseFactoryOverride;

  static void configureForTesting({
    String? databasePath,
    DatabaseFactory? databaseFactory,
  }) {
    _databasePathOverride = databasePath;
    _databaseFactoryOverride = databaseFactory;
  }

  static Future<void> resetForTesting() async {
    await _database?.close();
    _database = null;
    _databasePathOverride = null;
    _databaseFactoryOverride = null;
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = _databasePathOverride ??
        join(await getDatabasesPath(), 'med_tracker.db');
    final options = OpenDatabaseOptions(
      version: 3,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
    final factory = _databaseFactoryOverride;
    if (factory != null) {
      return await factory.openDatabase(path, options: options);
    }
    return await openDatabase(
      path,
      version: 3,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future _onCreate(Database db, int version) async {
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

    await db.execute('''
      CREATE TABLE blood_sugar_readings(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        glucose REAL NOT NULL,
        timestamp INTEGER NOT NULL,
        notes TEXT,
        type TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE medication_doses(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        medication_id INTEGER NOT NULL,
        scheduled_time INTEGER NOT NULL,
        taken_time INTEGER,
        is_taken INTEGER NOT NULL DEFAULT 0,
        notes TEXT,
        FOREIGN KEY (medication_id) REFERENCES medications (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE blood_pressure_readings(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        systolic INTEGER NOT NULL,
        diastolic INTEGER NOT NULL,
        heart_rate INTEGER,
        timestamp INTEGER NOT NULL,
        notes TEXT,
        context TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE weight_readings(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        weight REAL NOT NULL,
        unit TEXT NOT NULL,
        timestamp INTEGER NOT NULL,
        notes TEXT,
        body_fat_percentage REAL,
        muscle_mass REAL
      )
    ''');

    await db.execute('''
      CREATE TABLE medication_reminders(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        medication_id INTEGER NOT NULL,
        hour INTEGER NOT NULL,
        minute INTEGER NOT NULL,
        enabled INTEGER NOT NULL DEFAULT 1,
        FOREIGN KEY (medication_id) REFERENCES medications (id) ON DELETE CASCADE
      )
    ''');
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE blood_pressure_readings(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          systolic INTEGER NOT NULL,
          diastolic INTEGER NOT NULL,
          heart_rate INTEGER,
          timestamp INTEGER NOT NULL,
          notes TEXT,
          context TEXT NOT NULL
        )
      ''');

      await db.execute('''
        CREATE TABLE weight_readings(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          weight REAL NOT NULL,
          unit TEXT NOT NULL,
          timestamp INTEGER NOT NULL,
          notes TEXT,
          body_fat_percentage REAL,
          muscle_mass REAL
        )
      ''');
    }
    if (oldVersion < 3) {
      await db.execute('''
        CREATE TABLE medication_reminders(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          medication_id INTEGER NOT NULL,
          hour INTEGER NOT NULL,
          minute INTEGER NOT NULL,
          enabled INTEGER NOT NULL DEFAULT 1,
          FOREIGN KEY (medication_id) REFERENCES medications (id) ON DELETE CASCADE
        )
      ''');
    }
  }

  // Medication methods
  Future<int> insertMedication(Medication medication) async {
    final db = await database;
    return await db.insert('medications', medication.toMap());
  }

  Future<List<Medication>> getMedications() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'medications',
      where: 'is_active = ?',
      whereArgs: [1],
      orderBy: 'name ASC',
    );
    return List.generate(maps.length, (i) => Medication.fromMap(maps[i]));
  }

  Future<void> updateMedication(Medication medication) async {
    final db = await database;
    await db.update(
      'medications',
      medication.toMap(),
      where: 'id = ?',
      whereArgs: [medication.id],
    );
  }

  Future<void> deleteMedication(int id) async {
    final db = await database;
    await db.update(
      'medications',
      {'is_active': 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Blood sugar reading methods
  Future<int> insertBloodSugarReading(BloodSugarReading reading) async {
    final db = await database;
    return await db.insert('blood_sugar_readings', reading.toMap());
  }

  Future<List<BloodSugarReading>> getBloodSugarReadings({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final db = await database;
    String whereClause = '';
    List<dynamic> whereArgs = [];

    if (startDate != null && endDate != null) {
      whereClause = 'timestamp BETWEEN ? AND ?';
      whereArgs = [
        startDate.millisecondsSinceEpoch,
        endDate.millisecondsSinceEpoch
      ];
    }

    final List<Map<String, dynamic>> maps = await db.query(
      'blood_sugar_readings',
      where: whereClause.isNotEmpty ? whereClause : null,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: 'timestamp DESC',
    );
    return List.generate(
        maps.length, (i) => BloodSugarReading.fromMap(maps[i]));
  }

  Future<void> updateBloodSugarReading(BloodSugarReading reading) async {
    final db = await database;
    await db.update(
      'blood_sugar_readings',
      reading.toMap(),
      where: 'id = ?',
      whereArgs: [reading.id],
    );
  }

  Future<void> deleteBloodSugarReading(int id) async {
    final db = await database;
    await db.delete(
      'blood_sugar_readings',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Medication dose methods
  Future<int> insertMedicationDose(MedicationDose dose) async {
    final db = await database;
    return await db.insert('medication_doses', dose.toMap());
  }

  Future<List<MedicationDose>> getMedicationDoses({
    DateTime? date,
    int? medicationId,
  }) async {
    final db = await database;
    String whereClause = '';
    List<dynamic> whereArgs = [];

    if (date != null) {
      final startOfDay = DateTime(date.year, date.month, date.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));
      whereClause = 'scheduled_time BETWEEN ? AND ?';
      whereArgs = [
        startOfDay.millisecondsSinceEpoch,
        endOfDay.millisecondsSinceEpoch
      ];
    }

    if (medicationId != null) {
      if (whereClause.isNotEmpty) {
        whereClause += ' AND medication_id = ?';
      } else {
        whereClause = 'medication_id = ?';
      }
      whereArgs.add(medicationId);
    }

    final List<Map<String, dynamic>> maps = await db.query(
      'medication_doses',
      where: whereClause.isNotEmpty ? whereClause : null,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: 'scheduled_time ASC',
    );
    return List.generate(maps.length, (i) => MedicationDose.fromMap(maps[i]));
  }

  Future<void> updateMedicationDose(MedicationDose dose) async {
    final db = await database;
    await db.update(
      'medication_doses',
      dose.toMap(),
      where: 'id = ?',
      whereArgs: [dose.id],
    );
  }

  Future<void> deleteMedicationDose(int id) async {
    final db = await database;
    await db.delete(
      'medication_doses',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Blood pressure reading methods
  Future<int> insertBloodPressureReading(BloodPressureReading reading) async {
    final db = await database;
    return await db.insert('blood_pressure_readings', reading.toMap());
  }

  Future<List<BloodPressureReading>> getBloodPressureReadings({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final db = await database;
    String whereClause = '';
    List<dynamic> whereArgs = [];

    if (startDate != null && endDate != null) {
      whereClause = 'timestamp BETWEEN ? AND ?';
      whereArgs = [
        startDate.millisecondsSinceEpoch,
        endDate.millisecondsSinceEpoch
      ];
    }

    final List<Map<String, dynamic>> maps = await db.query(
      'blood_pressure_readings',
      where: whereClause.isNotEmpty ? whereClause : null,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: 'timestamp DESC',
    );
    return List.generate(
        maps.length, (i) => BloodPressureReading.fromMap(maps[i]));
  }

  Future<void> updateBloodPressureReading(BloodPressureReading reading) async {
    final db = await database;
    await db.update(
      'blood_pressure_readings',
      reading.toMap(),
      where: 'id = ?',
      whereArgs: [reading.id],
    );
  }

  Future<void> deleteBloodPressureReading(int id) async {
    final db = await database;
    await db.delete(
      'blood_pressure_readings',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Weight reading methods
  Future<int> insertWeightReading(WeightReading reading) async {
    final db = await database;
    return await db.insert('weight_readings', reading.toMap());
  }

  Future<List<WeightReading>> getWeightReadings({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final db = await database;
    String whereClause = '';
    List<dynamic> whereArgs = [];

    if (startDate != null && endDate != null) {
      whereClause = 'timestamp BETWEEN ? AND ?';
      whereArgs = [
        startDate.millisecondsSinceEpoch,
        endDate.millisecondsSinceEpoch
      ];
    }

    final List<Map<String, dynamic>> maps = await db.query(
      'weight_readings',
      where: whereClause.isNotEmpty ? whereClause : null,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: 'timestamp DESC',
    );
    return List.generate(maps.length, (i) => WeightReading.fromMap(maps[i]));
  }

  Future<void> updateWeightReading(WeightReading reading) async {
    final db = await database;
    await db.update(
      'weight_readings',
      reading.toMap(),
      where: 'id = ?',
      whereArgs: [reading.id],
    );
  }

  Future<void> deleteWeightReading(int id) async {
    final db = await database;
    await db.delete(
      'weight_readings',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Medication reminder methods
  Future<List<MedicationReminder>> getMedicationReminders({
    int? medicationId,
  }) async {
    final db = await database;
    final maps = await db.query(
      'medication_reminders',
      where: medicationId != null ? 'medication_id = ?' : null,
      whereArgs: medicationId != null ? [medicationId] : null,
      orderBy: 'hour ASC, minute ASC',
    );
    return List.generate(
      maps.length,
      (i) => MedicationReminder.fromMap(maps[i]),
    );
  }

  Future<int> insertMedicationReminder(MedicationReminder reminder) async {
    final db = await database;
    return await db.insert('medication_reminders', reminder.toMap());
  }

  Future<void> updateMedicationReminder(MedicationReminder reminder) async {
    final db = await database;
    await db.update(
      'medication_reminders',
      reminder.toMap(),
      where: 'id = ?',
      whereArgs: [reminder.id],
    );
  }

  Future<void> deleteMedicationReminder(int id) async {
    final db = await database;
    await db.delete(
      'medication_reminders',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> replaceMedicationReminders(
    int medicationId,
    List<MedicationReminder> reminders,
  ) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete(
        'medication_reminders',
        where: 'medication_id = ?',
        whereArgs: [medicationId],
      );
      for (final reminder in reminders) {
        await txn.insert(
          'medication_reminders',
          reminder.copyWith(medicationId: medicationId).toMap(),
        );
      }
    });
  }
}
