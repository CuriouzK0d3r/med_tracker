// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appTitle => 'MyVytals';

  @override
  String get home => 'Αρχική';

  @override
  String get medications => 'Φάρμακα';

  @override
  String get bloodSugar => 'Σάκχαρο Αίματος';

  @override
  String get bloodPressure => 'Πίεση Αίματος';

  @override
  String get weight => 'Βάρος';

  @override
  String get charts => 'Γραφήματα';

  @override
  String get exportData => 'Εξαγωγή Δεδομένων';

  @override
  String get goodMorning => 'Καλημέρα!';

  @override
  String get goodAfternoon => 'Καλό Απόγευμα!';

  @override
  String get january => 'Ιανουάριος';

  @override
  String get february => 'Φεβρουάριος';

  @override
  String get march => 'Μάρτιος';

  @override
  String get april => 'Απρίλιος';

  @override
  String get may => 'Μάιος';

  @override
  String get june => 'Ιούνιος';

  @override
  String get july => 'Ιούλιος';

  @override
  String get august => 'Αύγουστος';

  @override
  String get september => 'Σεπτέμβριος';

  @override
  String get october => 'Οκτώβριος';

  @override
  String get november => 'Νοέμβριος';

  @override
  String get december => 'Δεκέμβριος';

  @override
  String get monday => 'Δευτέρα';

  @override
  String get tuesday => 'Τρίτη';

  @override
  String get wednesday => 'Τετάρτη';

  @override
  String get thursday => 'Πέμπτη';

  @override
  String get friday => 'Παρασκευή';

  @override
  String get saturday => 'Σάββατο';

  @override
  String get sunday => 'Κυριακή';

  @override
  String get goodEvening => 'Καλησπέρα!';

  @override
  String get avgGlucose7d => 'Μέσος Όρος Γλυκόζης (7η)';

  @override
  String get avgBP7d => 'Μέσος Όρος Πίεσης (7η)';

  @override
  String avgWeight7d(String unit) {
    return 'Μέσος Όρος Βάρους (7η) $unit';
  }

  @override
  String get recentBloodSugarReadings => 'Πρόσφατες Μετρήσεις Σακχάρου';

  @override
  String get noReadingsYet =>
      'Δεν υπάρχουν μετρήσεις ακόμα. Προσθέστε την πρώτη σας μέτρηση!';

  @override
  String get quickActions => 'Γρήγορες Ενέργειες';

  @override
  String get logGlucose => 'Καταγραφή Γλυκόζης';

  @override
  String get addMed => 'Προσθήκη Φαρμάκου';

  @override
  String get exportAllData => 'Εξαγωγή Όλων των Δεδομένων';

  @override
  String get noMedicationsYet => 'Δεν έχουν προστεθεί φάρμακα ακόμα';

  @override
  String get tapToAddFirstMedication =>
      'Πατήστε το κουμπί + για να προσθέσετε το πρώτο σας φάρμακο';

  @override
  String get edit => 'Επεξεργασία';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get dosage => 'Δοσολογία';

  @override
  String get frequency => 'Συχνότητα';

  @override
  String get notes => 'Σημειώσεις';

  @override
  String get addMedication => 'Προσθήκη Φαρμάκου';

  @override
  String get editMedication => 'Επεξεργασία Φαρμάκου';

  @override
  String get medicationName => 'Όνομα Φαρμάκου';

  @override
  String get medicationNameHint => 'π.χ., Μετφορμίνη';

  @override
  String get dosageHint => 'π.χ., 500mg';

  @override
  String get frequencyHint => 'π.χ., Δύο φορές την ημέρα';

  @override
  String get notesOptional => 'Σημειώσεις (προαιρετικό)';

  @override
  String get additionalNotes => 'Επιπλέον σημειώσεις';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get confirmDelete => 'Επιβεβαίωση Διαγραφής';

  @override
  String get deleteMedicationConfirm =>
      'Είστε σίγουροι ότι θέλετε να διαγράψετε αυτό το φάρμακο;';

  @override
  String get noBloodSugarReadingsYet => 'Δεν υπάρχουν μετρήσεις σακχάρου ακόμα';

  @override
  String get tapToAddFirstReading =>
      'Πατήστε το κουμπί + για να προσθέσετε την πρώτη σας μέτρηση';

  @override
  String get sevenDaySummary => 'Σύνοψη 7 Ημερών';

  @override
  String get average => 'Μέσος Όρος';

  @override
  String get readings => 'Μετρήσεις';

  @override
  String get addReading => 'Προσθήκη Μέτρησης';

  @override
  String get editReading => 'Επεξεργασία Μέτρησης';

  @override
  String get glucoseLevel => 'Επίπεδο Γλυκόζης';

  @override
  String get readingType => 'Τύπος Μέτρησης';

  @override
  String get dateTime => 'Ημερομηνία & Ώρα';

  @override
  String get fasting => 'Νηστείας';

  @override
  String get beforeMeal => 'Πριν το Φαγητό';

  @override
  String get afterMeal => 'Μετά το Φαγητό';

  @override
  String get bedtime => 'Πριν τον Ύπνο';

  @override
  String get random => 'Τυχαία';

  @override
  String get kilograms => 'Κιλά';

  @override
  String get pounds => 'Λίβρες';

  @override
  String get deleteMedicationTitle => 'Διαγραφή Φαρμάκου';

  @override
  String deleteMedicationMessage(String name) {
    return 'Είστε σίγουροι ότι θέλετε να διαγράψετε το \"$name\";';
  }

  @override
  String get medicationDeleted => 'Το φάρμακο διαγράφηκε';

  @override
  String get medicationAdded => 'Το φάρμακο προστέθηκε επιτυχώς';

  @override
  String get medicationUpdated => 'Το φάρμακο ενημερώθηκε επιτυχώς';

  @override
  String get fillRequiredFields =>
      'Παρακαλώ συμπληρώστε όλα τα απαιτούμενα πεδία';

  @override
  String get noBloodPressureReadingsYet =>
      'Δεν υπάρχουν μετρήσεις πίεσης ακόμα';

  @override
  String get noWeightReadingsYet => 'Δεν υπάρχουν μετρήσεις βάρους ακόμα';

  @override
  String get systolic => 'Συστολική';

  @override
  String get diastolic => 'Διαστολική';

  @override
  String get pulse => 'Σφυγμός';

  @override
  String get mmHg => 'mmHg';

  @override
  String get bpm => 'bpm';

  @override
  String get weightValue => 'Βάρος';

  @override
  String get unit => 'Μονάδα';

  @override
  String get bodyFatPercentage => 'Ποσοστό Λίπους %';

  @override
  String get muscleMass => 'Μυϊκή Μάζα';

  @override
  String get optional => 'Προαιρετικό';

  @override
  String get add => 'Προσθήκη';

  @override
  String get high => 'Υψηλό';

  @override
  String get normal => 'Κανονικό';

  @override
  String get low => 'Χαμηλό';

  @override
  String get target => 'Στόχος';

  @override
  String get range => 'Εύρος';

  @override
  String get chartsAndAnalytics => 'Γραφήματα & Αναλύσεις';

  @override
  String get exportScreen => 'Εξαγωγή Δεδομένων';

  @override
  String get allData => 'Όλα τα Δεδομένα';

  @override
  String get selectDataToExport => 'Επιλέξτε τα δεδομένα που θέλετε να εξάγετε';

  @override
  String get export => 'Εξαγωγή';

  @override
  String get downloading => 'Λήψη...';

  @override
  String get bloodSugarChart => 'Γράφημα Σακχάρου Αίματος';

  @override
  String get bloodPressureChart => 'Γράφημα Αρτηριακής Πίεσης';

  @override
  String get weightChart => 'Γράφημα Βάρους';

  @override
  String get last7Days => 'Τελευταίες 7 ημέρες';

  @override
  String get last14Days => 'Τελευταίες 14 ημέρες';

  @override
  String get last30Days => 'Τελευταίες 30 ημέρες';

  @override
  String get noDataAvailable =>
      'Δεν υπάρχουν διαθέσιμα δεδομένα για την επιλεγμένη περίοδο';

  @override
  String get highest => 'Υψηλότερη';

  @override
  String get addBloodSugarReading => 'Προσθήκη Μέτρησης Σακχάρου';

  @override
  String get glucoseLevelLabel => 'Επίπεδο Γλυκόζης (mg/dL)';

  @override
  String get glucoseLevelHint => 'π.χ., 120';

  @override
  String get dateAndTime => 'Ημερομηνία & Ώρα: ';

  @override
  String get pleaseEnterValidGlucose =>
      'Παρακαλώ εισάγετε έγκυρο επίπεδο γλυκόζης';

  @override
  String get readingAddedSuccessfully => 'Η μέτρηση προστέθηκε επιτυχώς';

  @override
  String get readingUpdatedSuccessfully => 'Η μέτρηση ενημερώθηκε επιτυχώς';

  @override
  String get deleteReading => 'Διαγραφή Μέτρησης';

  @override
  String deleteReadingConfirmation(String glucose) {
    return 'Είστε σίγουροι ότι θέλετε να διαγράψετε αυτήν την μέτρηση ($glucose mg/dL);';
  }

  @override
  String get readingDeleted => 'Η μέτρηση διαγράφηκε';

  @override
  String get averageBP => 'Μέση Πίεση';

  @override
  String get avgHeartRate => 'Μέσος Παλμός';

  @override
  String get addBloodPressureReading => 'Προσθήκη Μέτρησης Πίεσης';

  @override
  String get systolicPressure => 'Συστολική Πίεση (mmHg)';

  @override
  String get diastolicPressure => 'Διαστολική Πίεση (mmHg)';

  @override
  String get heartRate => 'Καρδιακός Παλμός (bpm)';

  @override
  String get heartRateOptional => 'Καρδιακός Παλμός (bpm) - Προαιρετικό';

  @override
  String get pleaseEnterValidBP => 'Παρακαλώ εισάγετε έγκυρες τιμές πίεσης';

  @override
  String get context => 'Περιβάλλον';

  @override
  String get resting => 'Ηρεμία';

  @override
  String get afterExercise => 'Μετά την Άσκηση';

  @override
  String get morning => 'Πρωί';

  @override
  String get evening => 'Βράδυ';

  @override
  String get beforeMedication => 'Πριν το Φάρμακο';

  @override
  String get afterMedication => 'Μετά το Φάρμακο';

  @override
  String get restingShort => 'Ηρεμία';

  @override
  String get afterExerciseShort => 'Άσκηση';

  @override
  String get morningShort => 'ΠΜ';

  @override
  String get eveningShort => 'ΜΜ';

  @override
  String get beforeMedicationShort => 'Πριν-Φάρμ';

  @override
  String get afterMedicationShort => 'Μετά-Φάρμ';

  @override
  String get weightChange => 'Αλλαγή Βάρους';

  @override
  String get addWeightReading => 'Προσθήκη Μέτρησης Βάρους';

  @override
  String get pleaseEnterValidWeight => 'Παρακαλώ εισάγετε έγκυρο βάρος';

  @override
  String get timePeriod => 'Χρονική Περίοδος';

  @override
  String get noDataForSelectedPeriod =>
      'Δεν υπάρχουν δεδομένα για την επιλεγμένη περίοδο';

  @override
  String get glucoseTrend => 'Τάση Γλυκόζης';

  @override
  String get lowRange => 'Χαμηλή (<70)';

  @override
  String get normalRange => 'Κανονική (70-180)';

  @override
  String get highRange => 'Υψηλή (>180)';

  @override
  String statisticsDays(int days) {
    return 'Στατιστικά ($days ημέρες)';
  }

  @override
  String get lowest => 'Χαμηλότερη';

  @override
  String get lowReadings => 'Χαμηλές Μετρήσεις';

  @override
  String get normalReadings => 'Κανονικές Μετρήσεις';

  @override
  String get highReadings => 'Υψηλές Μετρήσεις';

  @override
  String get readingTypesDistribution => 'Κατανομή Τύπων Μέτρησης';

  @override
  String get bloodPressureTrend => 'Τάση Αρτηριακής Πίεσης';

  @override
  String get bloodPressureStatistics => 'Στατιστικά Αρτηριακής Πίεσης';

  @override
  String get avgSystolic => 'Μ.Ο. Συστολικής';

  @override
  String get avgDiastolic => 'Μ.Ο. Διαστολικής';

  @override
  String get elevated => 'Αυξημένη';

  @override
  String get bloodPressureCategories => 'Κατηγορίες Αρτηριακής Πίεσης';

  @override
  String get bpCategoryNormal => 'Κανονική';

  @override
  String get bpCategoryElevated => 'Αυξημένη';

  @override
  String get bpCategoryStage1High => 'Στάδιο 1 Υψηλή';

  @override
  String get bpCategoryStage2High => 'Στάδιο 2 Υψηλή';

  @override
  String get bpCategoryCrisis => 'Κρίση';

  @override
  String get weightTrend => 'Τάση Βάρους';

  @override
  String get weightStatistics => 'Στατιστικά Βάρους';

  @override
  String get minWeight => 'Ελάχιστο Βάρος';

  @override
  String get maxWeight => 'Μέγιστο Βάρος';

  @override
  String get change => 'Αλλαγή';

  @override
  String get noBloodSugarData => 'Δεν υπάρχουν δεδομένα σακχάρου αίματος';

  @override
  String get addReadingsToSeeCharts =>
      'Προσθέστε μετρήσεις για να δείτε γραφήματα';

  @override
  String get noBloodPressureData => 'Δεν υπάρχουν δεδομένα αρτηριακής πίεσης';

  @override
  String get noWeightData => 'Δεν υπάρχουν δεδομένα βάρους';

  @override
  String get exportYourHealthData => 'Εξαγωγή των Δεδομένων Υγείας σας';

  @override
  String get exportDescription =>
      'Εξάγετε τα δεδομένα υγείας σας ως αρχεία PDF.';

  @override
  String get pdfFileInfo =>
      'Τα αρχεία PDF μπορούν να ανοίξουν σε οποιονδήποτε προβολέα PDF ή να μοιραστούν εύκολα.';

  @override
  String get allDataDescription => 'Εξαγωγή όλων των δεδομένων υγείας σας μαζί';

  @override
  String get medicationsDescription =>
      'Η λίστα φαρμάκων σας με δοσολογίες και σημειώσεις';

  @override
  String get bloodSugarReadings => 'Μετρήσεις Σακχάρου Αίματος';

  @override
  String get bloodSugarReadingsDescription =>
      'Όλες οι μετρήσεις γλυκόζης με χρονικές σημάνσεις';

  @override
  String get medicationDoses => 'Δόσεις Φαρμάκων';

  @override
  String get medicationDosesDescription =>
      'Προγραμματισμένες και ληφθείσες δόσεις φαρμάκων';

  @override
  String get bloodPressureReadings => 'Μετρήσεις Αρτηριακής Πίεσης';

  @override
  String get bloodPressureReadingsDescription =>
      'Μετρήσεις συστολικής/διαστολικής πίεσης με περιβάλλον';

  @override
  String get weightReadings => 'Μετρήσεις Βάρους';

  @override
  String get weightReadingsDescription => 'Μετρήσεις βάρους με σύνθεση σώματος';

  @override
  String get noData => 'Δεν Υπάρχουν Δεδομένα';

  @override
  String get noDataFoundToExport =>
      'Δεν βρέθηκαν δεδομένα για εξαγωγή. Ξεκινήστε πρώτα την παρακολούθηση των δεδομένων υγείας σας!';

  @override
  String noDataTypeFoundToExport(String dataType) {
    return 'Δεν βρέθηκαν δεδομένα $dataType για εξαγωγή.';
  }

  @override
  String get dataExportedSuccessfully => 'Τα δεδομένα εξήχθησαν επιτυχώς!';

  @override
  String filesExportedSuccessfully(int count) {
    return '$count αρχεία εξήχθησαν επιτυχώς!';
  }

  @override
  String errorExportingData(String error) {
    return 'Σφάλμα κατά την εξαγωγή δεδομένων: $error';
  }

  @override
  String get readingTypeFasting => 'Νηστείας';

  @override
  String get readingTypeBeforeMeal => 'Πριν το Φαγητό';

  @override
  String get readingTypeAfterMeal => 'Μετά το Φαγητό';

  @override
  String get readingTypeBedtime => 'Πριν τον Ύπνο';

  @override
  String get readingTypeRandom => 'Τυχαία';

  @override
  String get medicationsReport => 'Αναφορά Φαρμάκων';

  @override
  String get bloodSugarReadingsReport => 'Αναφορά Μετρήσεων Σακχάρου Αίματος';

  @override
  String get medicationDosesReport => 'Αναφορά Δόσεων Φαρμάκων';

  @override
  String get bloodPressureReadingsReport =>
      'Αναφορά Μετρήσεων Αρτηριακής Πίεσης';

  @override
  String get weightReadingsReport => 'Αναφορά Μετρήσεων Βάρους';

  @override
  String get id => 'ID';

  @override
  String get name => 'Όνομα';

  @override
  String get createdDate => 'Ημερομηνία Δημιουργίας';

  @override
  String get isActive => 'Είναι Ενεργό';

  @override
  String get yes => 'Ναι';

  @override
  String get no => 'Όχι';

  @override
  String get glucoseMgDl => 'Γλυκόζη (mg/dL)';

  @override
  String get date => 'Ημερομηνία';

  @override
  String get time => 'Ώρα';

  @override
  String get type => 'Τύπος';

  @override
  String get scheduledDate => 'Προγραμματισμένη Ημερομηνία';

  @override
  String get scheduledTime => 'Προγραμματισμένη Ώρα';

  @override
  String get takenDate => 'Ημερομηνία Λήψης';

  @override
  String get takenTime => 'Ώρα Λήψης';

  @override
  String get isTaken => 'Έχει Ληφθεί';

  @override
  String get unknownMedication => 'Άγνωστο Φάρμακο';

  @override
  String get systolicMmHg => 'Συστολική (mmHg)';

  @override
  String get diastolicMmHg => 'Διαστολική (mmHg)';

  @override
  String get heartRateBpm => 'Καρδιακός Παλμός (BPM)';

  @override
  String get category => 'Κατηγορία';

  @override
  String get noDataToExport => 'Δεν υπάρχουν δεδομένα για εξαγωγή';

  @override
  String get medTrackerDataExport => 'Εξαγωγή Δεδομένων MyVytals';

  @override
  String get reminders => 'Υπενθυμίσεις';

  @override
  String get addReminderTime => 'Προσθήκη ώρας';

  @override
  String get noReminderTimes => 'Δεν έχουν οριστεί ώρες υπενθύμισης';

  @override
  String get notificationsDisabled =>
      'Οι ειδοποιήσεις είναι απενεργοποιημένες. Ενεργοποιήστε τες στις ρυθμίσεις του συστήματος για να λαμβάνετε υπενθυμίσεις.';

  @override
  String get todaysSchedule => 'Σημερινό πρόγραμμα';

  @override
  String get noDosesScheduled =>
      'Δεν υπάρχουν προγραμματισμένες δόσεις για σήμερα.';

  @override
  String get taken => 'Ελήφθη';

  @override
  String get pending => 'Σε εκκρεμότητα';

  @override
  String get markAsTaken => 'Σήμανση ως ληφθείσα';

  @override
  String get undo => 'Αναίρεση';

  @override
  String get doseMarkedTaken => 'Η δόση σημάνθηκε ως ληφθείσα';

  @override
  String get doseMarkedNotTaken => 'Η δόση σημάνθηκε ως μη ληφθείσα';

  @override
  String get addAtLeastOneReminderTime =>
      'Προσθέστε τουλάχιστον μία ώρα υπενθύμισης ή απενεργοποιήστε τις υπενθυμίσεις.';

  @override
  String deleteReadingConfirmationGeneric(String reading) {
    return 'Είστε σίγουροι ότι θέλετε να διαγράψετε αυτήν τη μέτρηση ($reading);';
  }

  @override
  String get notificationChannelName => 'Υπενθυμίσεις φαρμάκων';

  @override
  String get notificationChannelDescription =>
      'Καθημερινές υπενθυμίσεις για τη λήψη προγραμματισμένων φαρμάκων';

  @override
  String get notificationReminderTitle => 'Ώρα για το φάρμακό σας';

  @override
  String notificationReminderBody(String medication, String dosage) {
    return 'Πάρτε $medication ($dosage)';
  }

  @override
  String get overview => 'Σύνοψη';

  @override
  String get overviewSubtitle => 'Η υγεία σου με μια ματιά';

  @override
  String get health => 'Υγεία';

  @override
  String get medsShort => 'Φάρμακα';

  @override
  String get exportShort => 'Εξαγωγή';

  @override
  String get sugarShort => 'Σάκχαρο';

  @override
  String get pressureShort => 'Πίεση';

  @override
  String daysShort(int count) {
    return '$count ημ.';
  }

  @override
  String get ok => 'Εντάξει';

  @override
  String get fieldRequired => 'Υποχρεωτικό';

  @override
  String get invalidNumber => 'Εισαγάγετε έγκυρο αριθμό';

  @override
  String get systolicHint => 'π.χ., 120';

  @override
  String get diastolicHint => 'π.χ., 80';

  @override
  String get heartRateHint => 'π.χ., 72';

  @override
  String get weightHint => 'π.χ., 70,5';

  @override
  String get bodyFatHint => 'π.χ., 15,5';

  @override
  String get muscleMassHint => 'π.χ., 45,2';

  @override
  String bodyFatValue(String value) {
    return '$value% λίπος';
  }

  @override
  String muscleMassValue(String value) {
    return '$value μυϊκή';
  }
}
