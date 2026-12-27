import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_el.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('el'),
    Locale('en')
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'MyVytals'**
  String get appTitle;

  /// Home tab label
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Export option for medications
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get medications;

  /// Blood sugar tab label
  ///
  /// In en, this message translates to:
  /// **'Blood Sugar'**
  String get bloodSugar;

  /// Blood pressure tab label
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure'**
  String get bloodPressure;

  /// Weight tab label
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// Charts tab label
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get charts;

  /// Export screen title
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get exportData;

  /// Morning greeting
  ///
  /// In en, this message translates to:
  /// **'Good Morning!'**
  String get goodMorning;

  /// Afternoon greeting
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon!'**
  String get goodAfternoon;

  /// January month
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// February month
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get february;

  /// March month
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get march;

  /// April month
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get april;

  /// May month
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get may;

  /// June month
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get june;

  /// July month
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get july;

  /// August month
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// September month
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get september;

  /// October month
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get october;

  /// November month
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get november;

  /// December month
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get december;

  /// Monday
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  /// Tuesday
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesday;

  /// Wednesday
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesday;

  /// Thursday
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursday;

  /// Friday
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get friday;

  /// Saturday
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get saturday;

  /// Sunday
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunday;

  /// Evening greeting
  ///
  /// In en, this message translates to:
  /// **'Good Evening!'**
  String get goodEvening;

  /// Average glucose for 7 days
  ///
  /// In en, this message translates to:
  /// **'Avg Glucose (7d)'**
  String get avgGlucose7d;

  /// Average blood pressure for 7 days
  ///
  /// In en, this message translates to:
  /// **'Avg BP (7d)'**
  String get avgBP7d;

  /// Average weight for 7 days with placeholder for unit
  ///
  /// In en, this message translates to:
  /// **'Avg Weight (7d) {unit}'**
  String avgWeight7d(String unit);

  /// Title for recent blood sugar readings section
  ///
  /// In en, this message translates to:
  /// **'Recent Blood Sugar Readings'**
  String get recentBloodSugarReadings;

  /// Message when no readings are available
  ///
  /// In en, this message translates to:
  /// **'No readings yet. Add your first reading!'**
  String get noReadingsYet;

  /// Quick actions section title
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// Button to log glucose reading
  ///
  /// In en, this message translates to:
  /// **'Log Glucose'**
  String get logGlucose;

  /// Button to add medication
  ///
  /// In en, this message translates to:
  /// **'Add Med'**
  String get addMed;

  /// Button to export all data
  ///
  /// In en, this message translates to:
  /// **'Export All Data'**
  String get exportAllData;

  /// Message when no medications are added
  ///
  /// In en, this message translates to:
  /// **'No medications added yet'**
  String get noMedicationsYet;

  /// Instruction to add first medication
  ///
  /// In en, this message translates to:
  /// **'Tap the + button to add your first medication'**
  String get tapToAddFirstMedication;

  /// Edit menu option
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Delete menu option
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Medication dosage label
  ///
  /// In en, this message translates to:
  /// **'Dosage'**
  String get dosage;

  /// Medication frequency label
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// Notes label
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// Add medication dialog title
  ///
  /// In en, this message translates to:
  /// **'Add Medication'**
  String get addMedication;

  /// Edit medication dialog title
  ///
  /// In en, this message translates to:
  /// **'Edit Medication'**
  String get editMedication;

  /// Medication name field label
  ///
  /// In en, this message translates to:
  /// **'Medication Name'**
  String get medicationName;

  /// Medication name field hint
  ///
  /// In en, this message translates to:
  /// **'e.g., Metformin'**
  String get medicationNameHint;

  /// Dosage field hint
  ///
  /// In en, this message translates to:
  /// **'e.g., 500mg'**
  String get dosageHint;

  /// Frequency field hint
  ///
  /// In en, this message translates to:
  /// **'e.g., Twice daily'**
  String get frequencyHint;

  /// Notes input label
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptional;

  /// Notes input hint
  ///
  /// In en, this message translates to:
  /// **'Additional notes'**
  String get additionalNotes;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Save button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Delete confirmation dialog title
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get confirmDelete;

  /// Delete medication confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this medication?'**
  String get deleteMedicationConfirm;

  /// Message when no blood sugar readings
  ///
  /// In en, this message translates to:
  /// **'No blood sugar readings yet'**
  String get noBloodSugarReadingsYet;

  /// Instruction to add first reading
  ///
  /// In en, this message translates to:
  /// **'Tap the + button to add your first reading'**
  String get tapToAddFirstReading;

  /// Seven day summary title
  ///
  /// In en, this message translates to:
  /// **'7-Day Summary'**
  String get sevenDaySummary;

  /// Statistics label for average value
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get average;

  /// Readings label
  ///
  /// In en, this message translates to:
  /// **'Readings'**
  String get readings;

  /// Add reading dialog title
  ///
  /// In en, this message translates to:
  /// **'Add Reading'**
  String get addReading;

  /// Edit reading dialog title
  ///
  /// In en, this message translates to:
  /// **'Edit Reading'**
  String get editReading;

  /// Glucose level field label
  ///
  /// In en, this message translates to:
  /// **'Glucose Level'**
  String get glucoseLevel;

  /// Reading type label
  ///
  /// In en, this message translates to:
  /// **'Reading Type'**
  String get readingType;

  /// Date and time field label
  ///
  /// In en, this message translates to:
  /// **'Date & Time'**
  String get dateTime;

  /// Fasting reading type
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get fasting;

  /// Before meal reading type
  ///
  /// In en, this message translates to:
  /// **'Before Meal'**
  String get beforeMeal;

  /// After meal reading type
  ///
  /// In en, this message translates to:
  /// **'After Meal'**
  String get afterMeal;

  /// Bedtime reading type
  ///
  /// In en, this message translates to:
  /// **'Bedtime'**
  String get bedtime;

  /// Random reading type
  ///
  /// In en, this message translates to:
  /// **'Random'**
  String get random;

  /// Kilograms weight unit
  ///
  /// In en, this message translates to:
  /// **'Kilograms'**
  String get kilograms;

  /// Pounds weight unit
  ///
  /// In en, this message translates to:
  /// **'Pounds'**
  String get pounds;

  /// Delete medication dialog title
  ///
  /// In en, this message translates to:
  /// **'Delete Medication'**
  String get deleteMedicationTitle;

  /// Delete medication confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String deleteMedicationMessage(String name);

  /// Message shown when medication is deleted
  ///
  /// In en, this message translates to:
  /// **'Medication deleted'**
  String get medicationDeleted;

  /// Message shown when medication is added
  ///
  /// In en, this message translates to:
  /// **'Medication added successfully'**
  String get medicationAdded;

  /// Message shown when medication is updated
  ///
  /// In en, this message translates to:
  /// **'Medication updated successfully'**
  String get medicationUpdated;

  /// Error message for empty required fields
  ///
  /// In en, this message translates to:
  /// **'Please fill in all required fields'**
  String get fillRequiredFields;

  /// Message when no blood pressure readings
  ///
  /// In en, this message translates to:
  /// **'No blood pressure readings yet'**
  String get noBloodPressureReadingsYet;

  /// Message when no weight readings
  ///
  /// In en, this message translates to:
  /// **'No weight readings yet'**
  String get noWeightReadingsYet;

  /// Legend label for systolic pressure
  ///
  /// In en, this message translates to:
  /// **'Systolic'**
  String get systolic;

  /// Legend label for diastolic pressure
  ///
  /// In en, this message translates to:
  /// **'Diastolic'**
  String get diastolic;

  /// Pulse/heart rate label
  ///
  /// In en, this message translates to:
  /// **'Pulse'**
  String get pulse;

  /// Blood pressure unit
  ///
  /// In en, this message translates to:
  /// **'mmHg'**
  String get mmHg;

  /// Beats per minute unit
  ///
  /// In en, this message translates to:
  /// **'bpm'**
  String get bpm;

  /// Weight value label
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weightValue;

  /// Unit selection label
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// Body fat percentage label
  ///
  /// In en, this message translates to:
  /// **'Body Fat %'**
  String get bodyFatPercentage;

  /// Muscle mass label
  ///
  /// In en, this message translates to:
  /// **'Muscle Mass'**
  String get muscleMass;

  /// Optional field indicator
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// Add button text
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// Statistics label for high readings
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// Statistics label for normal readings
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// Low reading indicator
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// Target value label
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get target;

  /// Range label
  ///
  /// In en, this message translates to:
  /// **'Range'**
  String get range;

  /// Charts and analytics screen title
  ///
  /// In en, this message translates to:
  /// **'Charts & Analytics'**
  String get chartsAndAnalytics;

  /// Export screen title
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get exportScreen;

  /// Export option for all data
  ///
  /// In en, this message translates to:
  /// **'All Data'**
  String get allData;

  /// Export screen description
  ///
  /// In en, this message translates to:
  /// **'Select the data you want to export'**
  String get selectDataToExport;

  /// Export button text
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// Download in progress message
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get downloading;

  /// Blood sugar chart title
  ///
  /// In en, this message translates to:
  /// **'Blood Sugar Chart'**
  String get bloodSugarChart;

  /// Blood pressure chart title
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure Chart'**
  String get bloodPressureChart;

  /// Weight chart title
  ///
  /// In en, this message translates to:
  /// **'Weight Chart'**
  String get weightChart;

  /// Last 7 days filter
  ///
  /// In en, this message translates to:
  /// **'Last 7 Days'**
  String get last7Days;

  /// Last 14 days filter
  ///
  /// In en, this message translates to:
  /// **'Last 14 Days'**
  String get last14Days;

  /// Last 30 days filter
  ///
  /// In en, this message translates to:
  /// **'Last 30 Days'**
  String get last30Days;

  /// No data message for charts
  ///
  /// In en, this message translates to:
  /// **'No data available for the selected period'**
  String get noDataAvailable;

  /// Statistics label for highest value
  ///
  /// In en, this message translates to:
  /// **'Highest'**
  String get highest;

  /// Add blood sugar reading dialog title
  ///
  /// In en, this message translates to:
  /// **'Add Blood Sugar Reading'**
  String get addBloodSugarReading;

  /// Glucose level input label
  ///
  /// In en, this message translates to:
  /// **'Glucose Level (mg/dL)'**
  String get glucoseLevelLabel;

  /// Glucose level input hint
  ///
  /// In en, this message translates to:
  /// **'e.g., 120'**
  String get glucoseLevelHint;

  /// Date and time label
  ///
  /// In en, this message translates to:
  /// **'Date & Time: '**
  String get dateAndTime;

  /// Invalid glucose error message
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid glucose level'**
  String get pleaseEnterValidGlucose;

  /// Reading added success message
  ///
  /// In en, this message translates to:
  /// **'Reading added successfully'**
  String get readingAddedSuccessfully;

  /// Reading updated success message
  ///
  /// In en, this message translates to:
  /// **'Reading updated successfully'**
  String get readingUpdatedSuccessfully;

  /// Delete reading dialog title
  ///
  /// In en, this message translates to:
  /// **'Delete Reading'**
  String get deleteReading;

  /// Delete reading confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this reading ({glucose} mg/dL)?'**
  String deleteReadingConfirmation(String glucose);

  /// Reading deleted message
  ///
  /// In en, this message translates to:
  /// **'Reading deleted'**
  String get readingDeleted;

  /// Average blood pressure label
  ///
  /// In en, this message translates to:
  /// **'Average BP'**
  String get averageBP;

  /// Average heart rate label
  ///
  /// In en, this message translates to:
  /// **'Avg Heart Rate'**
  String get avgHeartRate;

  /// Add blood pressure reading dialog title
  ///
  /// In en, this message translates to:
  /// **'Add Blood Pressure Reading'**
  String get addBloodPressureReading;

  /// Systolic pressure input label
  ///
  /// In en, this message translates to:
  /// **'Systolic Pressure (mmHg)'**
  String get systolicPressure;

  /// Diastolic pressure input label
  ///
  /// In en, this message translates to:
  /// **'Diastolic Pressure (mmHg)'**
  String get diastolicPressure;

  /// Heart rate input label
  ///
  /// In en, this message translates to:
  /// **'Heart Rate (bpm)'**
  String get heartRate;

  /// Heart rate optional input label
  ///
  /// In en, this message translates to:
  /// **'Heart Rate (bpm) - Optional'**
  String get heartRateOptional;

  /// Invalid blood pressure error message
  ///
  /// In en, this message translates to:
  /// **'Please enter valid blood pressure values'**
  String get pleaseEnterValidBP;

  /// Context label
  ///
  /// In en, this message translates to:
  /// **'Context'**
  String get context;

  /// Resting blood pressure context
  ///
  /// In en, this message translates to:
  /// **'Resting'**
  String get resting;

  /// After exercise blood pressure context
  ///
  /// In en, this message translates to:
  /// **'After Exercise'**
  String get afterExercise;

  /// Morning blood pressure context
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get morning;

  /// Evening blood pressure context
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get evening;

  /// Before medication blood pressure context
  ///
  /// In en, this message translates to:
  /// **'Before Medication'**
  String get beforeMedication;

  /// After medication blood pressure context
  ///
  /// In en, this message translates to:
  /// **'After Medication'**
  String get afterMedication;

  /// Short form for resting blood pressure context
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get restingShort;

  /// Short form for after exercise blood pressure context
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get afterExerciseShort;

  /// Short form for morning blood pressure context
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get morningShort;

  /// Short form for evening blood pressure context
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get eveningShort;

  /// Short form for before medication blood pressure context
  ///
  /// In en, this message translates to:
  /// **'Pre-Med'**
  String get beforeMedicationShort;

  /// Short form for after medication blood pressure context
  ///
  /// In en, this message translates to:
  /// **'Post-Med'**
  String get afterMedicationShort;

  /// Weight change label
  ///
  /// In en, this message translates to:
  /// **'Weight Change'**
  String get weightChange;

  /// Add weight reading dialog title
  ///
  /// In en, this message translates to:
  /// **'Add Weight Reading'**
  String get addWeightReading;

  /// Invalid weight error message
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid weight'**
  String get pleaseEnterValidWeight;

  /// Label for time period selection
  ///
  /// In en, this message translates to:
  /// **'Time Period'**
  String get timePeriod;

  /// Message when no data is available for the selected time period
  ///
  /// In en, this message translates to:
  /// **'No data for selected period'**
  String get noDataForSelectedPeriod;

  /// Chart title for glucose trend
  ///
  /// In en, this message translates to:
  /// **'Glucose Trend'**
  String get glucoseTrend;

  /// Legend label for low glucose range
  ///
  /// In en, this message translates to:
  /// **'Low (<70)'**
  String get lowRange;

  /// Legend label for normal glucose range
  ///
  /// In en, this message translates to:
  /// **'Normal (70-180)'**
  String get normalRange;

  /// Legend label for high glucose range
  ///
  /// In en, this message translates to:
  /// **'High (>180)'**
  String get highRange;

  /// Statistics card title with days parameter
  ///
  /// In en, this message translates to:
  /// **'Statistics ({days} days)'**
  String statisticsDays(int days);

  /// Statistics label for lowest value
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get lowest;

  /// Statistics label for low readings count
  ///
  /// In en, this message translates to:
  /// **'Low Readings'**
  String get lowReadings;

  /// Statistics label for normal readings count
  ///
  /// In en, this message translates to:
  /// **'Normal Readings'**
  String get normalReadings;

  /// Statistics label for high readings count
  ///
  /// In en, this message translates to:
  /// **'High Readings'**
  String get highReadings;

  /// Chart title for reading types distribution
  ///
  /// In en, this message translates to:
  /// **'Reading Types Distribution'**
  String get readingTypesDistribution;

  /// Chart title for blood pressure trend
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure Trend'**
  String get bloodPressureTrend;

  /// Chart title for blood pressure statistics
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure Statistics'**
  String get bloodPressureStatistics;

  /// Statistics label for average systolic pressure
  ///
  /// In en, this message translates to:
  /// **'Avg Systolic'**
  String get avgSystolic;

  /// Statistics label for average diastolic pressure
  ///
  /// In en, this message translates to:
  /// **'Avg Diastolic'**
  String get avgDiastolic;

  /// Statistics label for elevated readings
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get elevated;

  /// Chart title for blood pressure categories
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure Categories'**
  String get bloodPressureCategories;

  /// Blood pressure category: Normal
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get bpCategoryNormal;

  /// Blood pressure category: Elevated
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get bpCategoryElevated;

  /// Blood pressure category: Stage 1 High
  ///
  /// In en, this message translates to:
  /// **'Stage 1 High'**
  String get bpCategoryStage1High;

  /// Blood pressure category: Stage 2 High
  ///
  /// In en, this message translates to:
  /// **'Stage 2 High'**
  String get bpCategoryStage2High;

  /// Blood pressure category: Crisis
  ///
  /// In en, this message translates to:
  /// **'Crisis'**
  String get bpCategoryCrisis;

  /// Chart title for weight trend
  ///
  /// In en, this message translates to:
  /// **'Weight Trend'**
  String get weightTrend;

  /// Chart title for weight statistics
  ///
  /// In en, this message translates to:
  /// **'Weight Statistics'**
  String get weightStatistics;

  /// Statistics label for minimum weight
  ///
  /// In en, this message translates to:
  /// **'Min Weight'**
  String get minWeight;

  /// Statistics label for maximum weight
  ///
  /// In en, this message translates to:
  /// **'Max Weight'**
  String get maxWeight;

  /// Statistics label for weight change
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// Message when no blood sugar data is available
  ///
  /// In en, this message translates to:
  /// **'No blood sugar data'**
  String get noBloodSugarData;

  /// Instruction to add readings for charts
  ///
  /// In en, this message translates to:
  /// **'Add readings to see charts'**
  String get addReadingsToSeeCharts;

  /// Message when no blood pressure data is available
  ///
  /// In en, this message translates to:
  /// **'No blood pressure data'**
  String get noBloodPressureData;

  /// Message when no weight data is available
  ///
  /// In en, this message translates to:
  /// **'No weight data'**
  String get noWeightData;

  /// Header title in export screen
  ///
  /// In en, this message translates to:
  /// **'Export Your Health Data'**
  String get exportYourHealthData;

  /// Description of export functionality
  ///
  /// In en, this message translates to:
  /// **'Export your health data as PDF files.'**
  String get exportDescription;

  /// Information about PDF file compatibility
  ///
  /// In en, this message translates to:
  /// **'PDF files can be opened in any PDF viewer or shared easily.'**
  String get pdfFileInfo;

  /// Description for all data export option
  ///
  /// In en, this message translates to:
  /// **'Export all your health data in one go'**
  String get allDataDescription;

  /// Description for medications export option
  ///
  /// In en, this message translates to:
  /// **'Your medication list with dosages and notes'**
  String get medicationsDescription;

  /// Export option for blood sugar readings
  ///
  /// In en, this message translates to:
  /// **'Blood Sugar Readings'**
  String get bloodSugarReadings;

  /// Description for blood sugar readings export option
  ///
  /// In en, this message translates to:
  /// **'All glucose measurements with timestamps'**
  String get bloodSugarReadingsDescription;

  /// Export option for medication doses
  ///
  /// In en, this message translates to:
  /// **'Medication Doses'**
  String get medicationDoses;

  /// Description for medication doses export option
  ///
  /// In en, this message translates to:
  /// **'Scheduled and taken medication doses'**
  String get medicationDosesDescription;

  /// Export option for blood pressure readings
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure Readings'**
  String get bloodPressureReadings;

  /// Description for blood pressure readings export option
  ///
  /// In en, this message translates to:
  /// **'Systolic/diastolic readings with context'**
  String get bloodPressureReadingsDescription;

  /// Export option for weight readings
  ///
  /// In en, this message translates to:
  /// **'Weight Readings'**
  String get weightReadings;

  /// Description for weight readings export option
  ///
  /// In en, this message translates to:
  /// **'Weight measurements with body composition'**
  String get weightReadingsDescription;

  /// Dialog title when no data is found
  ///
  /// In en, this message translates to:
  /// **'No Data'**
  String get noData;

  /// Message when no data is available for export
  ///
  /// In en, this message translates to:
  /// **'No data found to export. Start tracking your health data first!'**
  String get noDataFoundToExport;

  /// Message when no specific data type is available for export
  ///
  /// In en, this message translates to:
  /// **'No {dataType} data found to export.'**
  String noDataTypeFoundToExport(String dataType);

  /// Success message for single file export
  ///
  /// In en, this message translates to:
  /// **'Data exported successfully!'**
  String get dataExportedSuccessfully;

  /// Success message for multiple files export
  ///
  /// In en, this message translates to:
  /// **'{count} files exported successfully!'**
  String filesExportedSuccessfully(int count);

  /// Error message when export fails
  ///
  /// In en, this message translates to:
  /// **'Error exporting data: {error}'**
  String errorExportingData(String error);

  /// Reading type: Fasting
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get readingTypeFasting;

  /// Reading type: Before Meal
  ///
  /// In en, this message translates to:
  /// **'Before Meal'**
  String get readingTypeBeforeMeal;

  /// Reading type: After Meal
  ///
  /// In en, this message translates to:
  /// **'After Meal'**
  String get readingTypeAfterMeal;

  /// Reading type: Bedtime
  ///
  /// In en, this message translates to:
  /// **'Bedtime'**
  String get readingTypeBedtime;

  /// Reading type: Random
  ///
  /// In en, this message translates to:
  /// **'Random'**
  String get readingTypeRandom;

  /// Title for medications PDF report
  ///
  /// In en, this message translates to:
  /// **'Medications Report'**
  String get medicationsReport;

  /// Title for blood sugar readings PDF report
  ///
  /// In en, this message translates to:
  /// **'Blood Sugar Readings Report'**
  String get bloodSugarReadingsReport;

  /// Title for medication doses PDF report
  ///
  /// In en, this message translates to:
  /// **'Medication Doses Report'**
  String get medicationDosesReport;

  /// Title for blood pressure readings PDF report
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure Readings Report'**
  String get bloodPressureReadingsReport;

  /// Title for weight readings PDF report
  ///
  /// In en, this message translates to:
  /// **'Weight Readings Report'**
  String get weightReadingsReport;

  /// ID column header in reports
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get id;

  /// Name column header
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Created date column header
  ///
  /// In en, this message translates to:
  /// **'Created Date'**
  String get createdDate;

  /// Is active column header
  ///
  /// In en, this message translates to:
  /// **'Is Active'**
  String get isActive;

  /// Yes text
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No text
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// Glucose column header with unit
  ///
  /// In en, this message translates to:
  /// **'Glucose (mg/dL)'**
  String get glucoseMgDl;

  /// Date column header
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// Time column header
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// Type column header
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// Scheduled date column header
  ///
  /// In en, this message translates to:
  /// **'Scheduled Date'**
  String get scheduledDate;

  /// Scheduled time column header
  ///
  /// In en, this message translates to:
  /// **'Scheduled Time'**
  String get scheduledTime;

  /// Taken date column header
  ///
  /// In en, this message translates to:
  /// **'Taken Date'**
  String get takenDate;

  /// Taken time column header
  ///
  /// In en, this message translates to:
  /// **'Taken Time'**
  String get takenTime;

  /// Is taken column header
  ///
  /// In en, this message translates to:
  /// **'Is Taken'**
  String get isTaken;

  /// Text for unknown medication in reports
  ///
  /// In en, this message translates to:
  /// **'Unknown Medication'**
  String get unknownMedication;

  /// Systolic pressure column header with unit
  ///
  /// In en, this message translates to:
  /// **'Systolic (mmHg)'**
  String get systolicMmHg;

  /// Diastolic pressure column header with unit
  ///
  /// In en, this message translates to:
  /// **'Diastolic (mmHg)'**
  String get diastolicMmHg;

  /// Heart rate column header with unit
  ///
  /// In en, this message translates to:
  /// **'Heart Rate (BPM)'**
  String get heartRateBpm;

  /// Category column header
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// Error message when no data is available for export
  ///
  /// In en, this message translates to:
  /// **'No data to export'**
  String get noDataToExport;

  /// Title for data export sharing
  ///
  /// In en, this message translates to:
  /// **'MyVytals Data Export'**
  String get medTrackerDataExport;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @addReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Add time'**
  String get addReminderTime;

  /// No description provided for @noReminderTimes.
  ///
  /// In en, this message translates to:
  /// **'No reminder times set'**
  String get noReminderTimes;

  /// No description provided for @notificationsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Notifications are disabled. Enable them in system settings to receive reminders.'**
  String get notificationsDisabled;

  /// No description provided for @todaysSchedule.
  ///
  /// In en, this message translates to:
  /// **'Today\'s schedule'**
  String get todaysSchedule;

  /// No description provided for @noDosesScheduled.
  ///
  /// In en, this message translates to:
  /// **'No medication doses scheduled for today.'**
  String get noDosesScheduled;

  /// No description provided for @taken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get taken;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @markAsTaken.
  ///
  /// In en, this message translates to:
  /// **'Mark as taken'**
  String get markAsTaken;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @doseMarkedTaken.
  ///
  /// In en, this message translates to:
  /// **'Dose marked as taken'**
  String get doseMarkedTaken;

  /// No description provided for @doseMarkedNotTaken.
  ///
  /// In en, this message translates to:
  /// **'Dose marked as not taken'**
  String get doseMarkedNotTaken;

  /// No description provided for @addAtLeastOneReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Add at least one reminder time or turn reminders off.'**
  String get addAtLeastOneReminderTime;

  /// Delete confirmation including the reading value
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this reading ({reading})?'**
  String deleteReadingConfirmationGeneric(String reading);

  /// No description provided for @notificationChannelName.
  ///
  /// In en, this message translates to:
  /// **'Medication reminders'**
  String get notificationChannelName;

  /// No description provided for @notificationChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Daily reminders to take scheduled medications'**
  String get notificationChannelDescription;

  /// No description provided for @notificationReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for your medication'**
  String get notificationReminderTitle;

  /// Body of a medication reminder notification
  ///
  /// In en, this message translates to:
  /// **'Take {medication} ({dosage})'**
  String notificationReminderBody(String medication, String dosage);

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @overviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your health at a glance'**
  String get overviewSubtitle;

  /// health
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// medsShort
  ///
  /// In en, this message translates to:
  /// **'Meds'**
  String get medsShort;

  /// exportShort
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportShort;

  /// sugarShort
  ///
  /// In en, this message translates to:
  /// **'Sugar'**
  String get sugarShort;

  /// pressureShort
  ///
  /// In en, this message translates to:
  /// **'Pressure'**
  String get pressureShort;

  /// daysShort
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String daysShort(int count);

  /// ok
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// fieldRequired
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get fieldRequired;

  /// invalidNumber
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get invalidNumber;

  /// systolicHint
  ///
  /// In en, this message translates to:
  /// **'e.g., 120'**
  String get systolicHint;

  /// diastolicHint
  ///
  /// In en, this message translates to:
  /// **'e.g., 80'**
  String get diastolicHint;

  /// heartRateHint
  ///
  /// In en, this message translates to:
  /// **'e.g., 72'**
  String get heartRateHint;

  /// weightHint
  ///
  /// In en, this message translates to:
  /// **'e.g., 70.5'**
  String get weightHint;

  /// bodyFatHint
  ///
  /// In en, this message translates to:
  /// **'e.g., 15.5'**
  String get bodyFatHint;

  /// muscleMassHint
  ///
  /// In en, this message translates to:
  /// **'e.g., 45.2'**
  String get muscleMassHint;

  /// bodyFatValue
  ///
  /// In en, this message translates to:
  /// **'{value}% BF'**
  String bodyFatValue(String value);

  /// muscleMassValue
  ///
  /// In en, this message translates to:
  /// **'{value} muscle'**
  String muscleMassValue(String value);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['el', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
