import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../services/medication_provider.dart';
import '../services/blood_sugar_provider.dart';
import '../services/blood_pressure_provider.dart';
import '../services/weight_provider.dart';
import '../models/blood_sugar_reading.dart';
import '../models/weight_reading.dart';
import '../theme/app_theme.dart';
import '../theme/status_colors.dart';
import '../widgets/app_widgets.dart';
import '../widgets/formatting.dart';
import '../widgets/forms/glucose_dialog.dart';
import '../widgets/forms/medication_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MedicationProvider>().loadMedications();
      context.read<BloodSugarProvider>().loadReadings();
      context.read<BloodPressureProvider>().loadReadings();
      context.read<WeightProvider>().loadReadings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF0F766E), Color(0xFF14B8A6)],
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: SvgPicture.asset(
                'assets/images/pill.svg',
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                localizations.appTitle,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                    ),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeCard(),
            const SizedBox(height: 24),
            SectionHeader(
              title: localizations.overview,
              subtitle: localizations.overviewSubtitle,
            ),
            _buildQuickStats(),
            const SizedBox(height: 24),
            _buildRecentReadings(),
            const SizedBox(height: 24),
            _buildQuickActions(),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    final now = DateTime.now();
    final greeting = _getGreeting(now.hour);
    final greetingIcon = _getGreetingIcon(now.hour);
    final dateGreeting = _getLocalizedDate(now);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 20, 16, 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F766E), Color(0xFF0D9488), Color(0xFF2DD4BF)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greeting,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 14,
                      color: Color(0xFFCCFBF1),
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        dateGreeting,
                        style: const TextStyle(
                          color: Color(0xFFE6FFFA),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.22),
              ),
            ),
            padding: const EdgeInsets.all(14),
            child: SvgPicture.asset(
              greetingIcon,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Consumer4<MedicationProvider, BloodSugarProvider,
        BloodPressureProvider, WeightProvider>(
      builder: (context, medProvider, bsProvider, bpProvider, weightProvider,
          child) {
        final avgGlucose = bsProvider.getAverageGlucose();
        final avgBP = bpProvider.getAverageBloodPressure();
        final avgWeight = weightProvider.getAverageWeight();
        final medicationCount = medProvider.medications.length;
        final localizations = AppLocalizations.of(context)!;

        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.medication_rounded,
                    color: AppColors.medication,
                    value: '$medicationCount',
                    label: localizations.medications,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.water_drop_rounded,
                    color: AppColors.glucose,
                    value: avgGlucose != null
                        ? avgGlucose.toStringAsFixed(0)
                        : '--',
                    label: localizations.avgGlucose7d,
                    unit: 'mg/dL',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.favorite_rounded,
                    color: AppColors.bloodPressure,
                    value: avgBP != null
                        ? '${avgBP['systolic']!.toStringAsFixed(0)}/${avgBP['diastolic']!.toStringAsFixed(0)}'
                        : '--/--',
                    label: localizations.avgBP7d,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.monitor_weight_rounded,
                    color: AppColors.weight,
                    value:
                        avgWeight != null ? avgWeight.toStringAsFixed(1) : '--',
                    label: localizations.avgWeight7d(
                        weightProvider.getMostCommonUnit()?.displayName ?? ''),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color color,
    required String value,
    required String label,
    String? unit,
  }) {
    final theme = Theme.of(context);
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconChip(icon: icon, color: color),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Flexible(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              if (unit != null && value != '--') ...[
                const SizedBox(width: 4),
                Text(
                  unit,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentReadings() {
    final localizations = AppLocalizations.of(context)!;

    return Consumer<BloodSugarProvider>(
      builder: (context, provider, child) {
        final recentReadings = provider.readings.take(3).toList();

        return AppCard(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: localizations.recentBloodSugarReadings,
                padding: const EdgeInsets.only(bottom: 4),
              ),
              if (recentReadings.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    localizations.noReadingsYet,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                )
              else
                ...recentReadings.map(
                  (reading) => _buildReadingTile(reading, context),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildReadingTile(BloodSugarReading reading, BuildContext context) {
    final timeStr = formatDateTime(context, reading.timestamp);
    final color = glucoseStatus(reading.glucose).color(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.tint(color),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.water_drop_rounded, size: 18, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${reading.glucose.toStringAsFixed(0)} mg/dL',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: color,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${reading.type.getLocalizedDisplayName(context)} • $timeStr',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
          StatusPill(
            label: _getGlucoseRangeLabel(reading.glucose),
            color: color,
          ),
        ],
      ),
    );
  }

  String _getGlucoseRangeLabel(double glucose) {
    final localizations = AppLocalizations.of(context)!;
    if (glucose < 70) return localizations.low;
    if (glucose > 180) return localizations.high;
    return localizations.normal;
  }

  Widget _buildQuickActions() {
    final localizations = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: localizations.quickActions),
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                icon: Icons.add,
                label: localizations.logGlucose,
                color: AppColors.glucose,
                onPressed: () => showGlucoseDialog(context),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                icon: Icons.medication_rounded,
                label: localizations.addMed,
                color: AppColors.medication,
                onPressed: () => showMedicationDialog(context),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return FilledButton.tonal(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.tint(color, 0.14),
        foregroundColor: color,
        minimumSize: const Size(0, 54),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22),
          const SizedBox(height: 6),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  String _getGreetingIcon(int hour) {
    if (hour >= 5 && hour < 12) return "assets/images/sunrise.svg";
    if (hour >= 12 && hour < 17) return "assets/images/sun.svg";
    if (hour >= 17 && hour < 20) return "assets/images/sunset.svg";
    return "assets/images/moon.svg";
  }

  String _getGreeting(int hour) {
    final localizations = AppLocalizations.of(context)!;
    if (hour >= 5 && hour < 12) return localizations.goodMorning;
    if (hour >= 12 && hour < 17) return localizations.goodAfternoon;
    return localizations.goodEvening;
  }

  String _getLocalizedDate(DateTime date) {
    return DateFormat.yMMMMd(AppLocalizations.of(context)!.localeName)
        .format(date);
  }
}
