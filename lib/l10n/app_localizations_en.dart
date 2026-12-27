// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MyVytals';

  @override
  String get home => 'Home';

  @override
  String get medications => 'Medications';

  @override
  String get bloodSugar => 'Blood Sugar';

  @override
  String get bloodPressure => 'Blood Pressure';

  @override
  String get weight => 'Weight';

  @override
  String get charts => 'Charts';

  @override
  String get exportData => 'Export Data';

  @override
  String get goodMorning => 'Good Morning!';

  @override
  String get goodAfternoon => 'Good Afternoon!';

  @override
  String get january => 'January';

  @override
  String get february => 'February';

  @override
  String get march => 'March';

  @override
  String get april => 'April';

  @override
  String get may => 'May';

  @override
  String get june => 'June';

  @override
  String get july => 'July';

  @override
  String get august => 'August';

  @override
  String get september => 'September';

  @override
  String get october => 'October';

  @override
  String get november => 'November';

  @override
  String get december => 'December';

  @override
  String get monday => 'Monday';

  @override
  String get tuesday => 'Tuesday';

  @override
  String get wednesday => 'Wednesday';

  @override
  String get thursday => 'Thursday';

  @override
  String get friday => 'Friday';

  @override
  String get saturday => 'Saturday';

  @override
  String get sunday => 'Sunday';

  @override
  String get goodEvening => 'Good Evening!';

  @override
  String get avgGlucose7d => 'Avg Glucose (7d)';

  @override
  String get avgBP7d => 'Avg BP (7d)';

  @override
  String avgWeight7d(String unit) {
    return 'Avg Weight (7d) $unit';
  }

  @override
  String get recentBloodSugarReadings => 'Recent Blood Sugar Readings';

  @override
  String get noReadingsYet => 'No readings yet. Add your first reading!';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get logGlucose => 'Log Glucose';

  @override
  String get addMed => 'Add Med';

  @override
  String get exportAllData => 'Export All Data';

  @override
  String get noMedicationsYet => 'No medications added yet';

  @override
  String get tapToAddFirstMedication =>
      'Tap the + button to add your first medication';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get dosage => 'Dosage';

  @override
  String get frequency => 'Frequency';

  @override
  String get notes => 'Notes';

  @override
  String get addMedication => 'Add Medication';

  @override
  String get editMedication => 'Edit Medication';

  @override
  String get medicationName => 'Medication Name';

  @override
  String get medicationNameHint => 'e.g., Metformin';

  @override
  String get dosageHint => 'e.g., 500mg';

  @override
  String get frequencyHint => 'e.g., Twice daily';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get additionalNotes => 'Additional notes';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get confirmDelete => 'Confirm Delete';

  @override
  String get deleteMedicationConfirm =>
      'Are you sure you want to delete this medication?';

  @override
  String get noBloodSugarReadingsYet => 'No blood sugar readings yet';

  @override
  String get tapToAddFirstReading =>
      'Tap the + button to add your first reading';

  @override
  String get sevenDaySummary => '7-Day Summary';

  @override
  String get average => 'Average';

  @override
  String get readings => 'Readings';

  @override
  String get addReading => 'Add Reading';

  @override
  String get editReading => 'Edit Reading';

  @override
  String get glucoseLevel => 'Glucose Level';

  @override
  String get readingType => 'Reading Type';

  @override
  String get dateTime => 'Date & Time';

  @override
  String get fasting => 'Fasting';

  @override
  String get beforeMeal => 'Before Meal';

  @override
  String get afterMeal => 'After Meal';

  @override
  String get bedtime => 'Bedtime';

  @override
  String get random => 'Random';

  @override
  String get kilograms => 'Kilograms';

  @override
  String get pounds => 'Pounds';

  @override
  String get deleteMedicationTitle => 'Delete Medication';

  @override
  String deleteMedicationMessage(String name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String get medicationDeleted => 'Medication deleted';

  @override
  String get medicationAdded => 'Medication added successfully';

  @override
  String get medicationUpdated => 'Medication updated successfully';

  @override
  String get fillRequiredFields => 'Please fill in all required fields';

  @override
  String get noBloodPressureReadingsYet => 'No blood pressure readings yet';

  @override
  String get noWeightReadingsYet => 'No weight readings yet';

  @override
  String get systolic => 'Systolic';

  @override
  String get diastolic => 'Diastolic';

  @override
  String get pulse => 'Pulse';

  @override
  String get mmHg => 'mmHg';

  @override
  String get bpm => 'bpm';

  @override
  String get weightValue => 'Weight';

  @override
  String get unit => 'Unit';

  @override
  String get bodyFatPercentage => 'Body Fat %';

  @override
  String get muscleMass => 'Muscle Mass';

  @override
  String get optional => 'Optional';

  @override
  String get add => 'Add';

  @override
  String get high => 'High';

  @override
  String get normal => 'Normal';

  @override
  String get low => 'Low';

  @override
  String get target => 'Target';

  @override
  String get range => 'Range';

  @override
  String get chartsAndAnalytics => 'Charts & Analytics';

  @override
  String get exportScreen => 'Export Data';

  @override
  String get allData => 'All Data';

  @override
  String get selectDataToExport => 'Select the data you want to export';

  @override
  String get export => 'Export';

  @override
  String get downloading => 'Downloading...';

  @override
  String get bloodSugarChart => 'Blood Sugar Chart';

  @override
  String get bloodPressureChart => 'Blood Pressure Chart';

  @override
  String get weightChart => 'Weight Chart';

  @override
  String get last7Days => 'Last 7 Days';

  @override
  String get last14Days => 'Last 14 Days';

  @override
  String get last30Days => 'Last 30 Days';

  @override
  String get noDataAvailable => 'No data available for the selected period';

  @override
  String get highest => 'Highest';

  @override
  String get addBloodSugarReading => 'Add Blood Sugar Reading';

  @override
  String get glucoseLevelLabel => 'Glucose Level (mg/dL)';

  @override
  String get glucoseLevelHint => 'e.g., 120';

  @override
  String get dateAndTime => 'Date & Time: ';

  @override
  String get pleaseEnterValidGlucose => 'Please enter a valid glucose level';

  @override
  String get readingAddedSuccessfully => 'Reading added successfully';

  @override
  String get readingUpdatedSuccessfully => 'Reading updated successfully';

  @override
  String get deleteReading => 'Delete Reading';

  @override
  String deleteReadingConfirmation(String glucose) {
    return 'Are you sure you want to delete this reading ($glucose mg/dL)?';
  }

  @override
  String get readingDeleted => 'Reading deleted';

  @override
  String get averageBP => 'Average BP';

  @override
  String get avgHeartRate => 'Avg Heart Rate';

  @override
  String get addBloodPressureReading => 'Add Blood Pressure Reading';

  @override
  String get systolicPressure => 'Systolic Pressure (mmHg)';

  @override
  String get diastolicPressure => 'Diastolic Pressure (mmHg)';

  @override
  String get heartRate => 'Heart Rate (bpm)';

  @override
  String get heartRateOptional => 'Heart Rate (bpm) - Optional';

  @override
  String get pleaseEnterValidBP => 'Please enter valid blood pressure values';

  @override
  String get context => 'Context';

  @override
  String get resting => 'Resting';

  @override
  String get afterExercise => 'After Exercise';

  @override
  String get morning => 'Morning';

  @override
  String get evening => 'Evening';

  @override
  String get beforeMedication => 'Before Medication';

  @override
  String get afterMedication => 'After Medication';

  @override
  String get restingShort => 'Rest';

  @override
  String get afterExerciseShort => 'Exercise';

  @override
  String get morningShort => 'AM';

  @override
  String get eveningShort => 'PM';

  @override
  String get beforeMedicationShort => 'Pre-Med';

  @override
  String get afterMedicationShort => 'Post-Med';

  @override
  String get weightChange => 'Weight Change';

  @override
  String get addWeightReading => 'Add Weight Reading';

  @override
  String get pleaseEnterValidWeight => 'Please enter a valid weight';

  @override
  String get timePeriod => 'Time Period';

  @override
  String get noDataForSelectedPeriod => 'No data for selected period';

  @override
  String get glucoseTrend => 'Glucose Trend';

  @override
  String get lowRange => 'Low (<70)';

  @override
  String get normalRange => 'Normal (70-180)';

  @override
  String get highRange => 'High (>180)';

  @override
  String statisticsDays(int days) {
    return 'Statistics ($days days)';
  }

  @override
  String get lowest => 'Lowest';

  @override
  String get lowReadings => 'Low Readings';

  @override
  String get normalReadings => 'Normal Readings';

  @override
  String get highReadings => 'High Readings';

  @override
  String get readingTypesDistribution => 'Reading Types Distribution';

  @override
  String get bloodPressureTrend => 'Blood Pressure Trend';

  @override
  String get bloodPressureStatistics => 'Blood Pressure Statistics';

  @override
  String get avgSystolic => 'Avg Systolic';

  @override
  String get avgDiastolic => 'Avg Diastolic';

  @override
  String get elevated => 'Elevated';

  @override
  String get bloodPressureCategories => 'Blood Pressure Categories';

  @override
  String get bpCategoryNormal => 'Normal';

  @override
  String get bpCategoryElevated => 'Elevated';

  @override
  String get bpCategoryStage1High => 'Stage 1 High';

  @override
  String get bpCategoryStage2High => 'Stage 2 High';

  @override
  String get bpCategoryCrisis => 'Crisis';

  @override
  String get weightTrend => 'Weight Trend';

  @override
  String get weightStatistics => 'Weight Statistics';

  @override
  String get minWeight => 'Min Weight';

  @override
  String get maxWeight => 'Max Weight';

  @override
  String get change => 'Change';

  @override
  String get noBloodSugarData => 'No blood sugar data';

  @override
  String get addReadingsToSeeCharts => 'Add readings to see charts';

  @override
  String get noBloodPressureData => 'No blood pressure data';

  @override
  String get noWeightData => 'No weight data';

  @override
  String get exportYourHealthData => 'Export Your Health Data';

  @override
  String get exportDescription => 'Export your health data as PDF files.';

  @override
  String get pdfFileInfo =>
      'PDF files can be opened in any PDF viewer or shared easily.';

  @override
  String get allDataDescription => 'Export all your health data in one go';

  @override
  String get medicationsDescription =>
      'Your medication list with dosages and notes';

  @override
  String get bloodSugarReadings => 'Blood Sugar Readings';

  @override
  String get bloodSugarReadingsDescription =>
      'All glucose measurements with timestamps';

  @override
  String get medicationDoses => 'Medication Doses';

  @override
  String get medicationDosesDescription =>
      'Scheduled and taken medication doses';

  @override
  String get bloodPressureReadings => 'Blood Pressure Readings';

  @override
  String get bloodPressureReadingsDescription =>
      'Systolic/diastolic readings with context';

  @override
  String get weightReadings => 'Weight Readings';

  @override
  String get weightReadingsDescription =>
      'Weight measurements with body composition';

  @override
  String get noData => 'No Data';

  @override
  String get noDataFoundToExport =>
      'No data found to export. Start tracking your health data first!';

  @override
  String noDataTypeFoundToExport(String dataType) {
    return 'No $dataType data found to export.';
  }

  @override
  String get dataExportedSuccessfully => 'Data exported successfully!';

  @override
  String filesExportedSuccessfully(int count) {
    return '$count files exported successfully!';
  }

  @override
  String errorExportingData(String error) {
    return 'Error exporting data: $error';
  }

  @override
  String get readingTypeFasting => 'Fasting';

  @override
  String get readingTypeBeforeMeal => 'Before Meal';

  @override
  String get readingTypeAfterMeal => 'After Meal';

  @override
  String get readingTypeBedtime => 'Bedtime';

  @override
  String get readingTypeRandom => 'Random';

  @override
  String get medicationsReport => 'Medications Report';

  @override
  String get bloodSugarReadingsReport => 'Blood Sugar Readings Report';

  @override
  String get medicationDosesReport => 'Medication Doses Report';

  @override
  String get bloodPressureReadingsReport => 'Blood Pressure Readings Report';

  @override
  String get weightReadingsReport => 'Weight Readings Report';

  @override
  String get id => 'ID';

  @override
  String get name => 'Name';

  @override
  String get createdDate => 'Created Date';

  @override
  String get isActive => 'Is Active';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get glucoseMgDl => 'Glucose (mg/dL)';

  @override
  String get date => 'Date';

  @override
  String get time => 'Time';

  @override
  String get type => 'Type';

  @override
  String get scheduledDate => 'Scheduled Date';

  @override
  String get scheduledTime => 'Scheduled Time';

  @override
  String get takenDate => 'Taken Date';

  @override
  String get takenTime => 'Taken Time';

  @override
  String get isTaken => 'Is Taken';

  @override
  String get unknownMedication => 'Unknown Medication';

  @override
  String get systolicMmHg => 'Systolic (mmHg)';

  @override
  String get diastolicMmHg => 'Diastolic (mmHg)';

  @override
  String get heartRateBpm => 'Heart Rate (BPM)';

  @override
  String get category => 'Category';

  @override
  String get noDataToExport => 'No data to export';

  @override
  String get medTrackerDataExport => 'MyVytals Data Export';

  @override
  String get reminders => 'Reminders';

  @override
  String get addReminderTime => 'Add time';

  @override
  String get noReminderTimes => 'No reminder times set';

  @override
  String get notificationsDisabled =>
      'Notifications are disabled. Enable them in system settings to receive reminders.';

  @override
  String get todaysSchedule => 'Today\'s schedule';

  @override
  String get noDosesScheduled => 'No medication doses scheduled for today.';

  @override
  String get taken => 'Taken';

  @override
  String get pending => 'Pending';

  @override
  String get markAsTaken => 'Mark as taken';

  @override
  String get undo => 'Undo';

  @override
  String get doseMarkedTaken => 'Dose marked as taken';

  @override
  String get doseMarkedNotTaken => 'Dose marked as not taken';

  @override
  String get addAtLeastOneReminderTime =>
      'Add at least one reminder time or turn reminders off.';

  @override
  String deleteReadingConfirmationGeneric(String reading) {
    return 'Are you sure you want to delete this reading ($reading)?';
  }

  @override
  String get notificationChannelName => 'Medication reminders';

  @override
  String get notificationChannelDescription =>
      'Daily reminders to take scheduled medications';

  @override
  String get notificationReminderTitle => 'Time for your medication';

  @override
  String notificationReminderBody(String medication, String dosage) {
    return 'Take $medication ($dosage)';
  }

  @override
  String get overview => 'Overview';

  @override
  String get overviewSubtitle => 'Your health at a glance';

  @override
  String get health => 'Health';

  @override
  String get medsShort => 'Meds';

  @override
  String get exportShort => 'Export';

  @override
  String get sugarShort => 'Sugar';

  @override
  String get pressureShort => 'Pressure';

  @override
  String daysShort(int count) {
    return '${count}d';
  }

  @override
  String get ok => 'OK';

  @override
  String get fieldRequired => 'Required';

  @override
  String get invalidNumber => 'Enter a valid number';

  @override
  String get systolicHint => 'e.g., 120';

  @override
  String get diastolicHint => 'e.g., 80';

  @override
  String get heartRateHint => 'e.g., 72';

  @override
  String get weightHint => 'e.g., 70.5';

  @override
  String get bodyFatHint => 'e.g., 15.5';

  @override
  String get muscleMassHint => 'e.g., 45.2';

  @override
  String bodyFatValue(String value) {
    return '$value% BF';
  }

  @override
  String muscleMassValue(String value) {
    return '$value muscle';
  }
}
