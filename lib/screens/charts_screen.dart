import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../models/blood_sugar_reading.dart';
import '../models/blood_pressure_reading.dart';
import '../models/weight_reading.dart';
import '../services/blood_sugar_provider.dart';
import '../services/blood_pressure_provider.dart';
import '../services/weight_provider.dart';
import '../theme/app_theme.dart';
import '../theme/status_colors.dart';
import '../widgets/app_widgets.dart';
import '../widgets/metric_tab_bar.dart';
import '../widgets/trend_chart.dart';
import 'weight_screen.dart' show formatChange;

class ChartsScreen extends StatefulWidget {
  const ChartsScreen({super.key});

  @override
  State<ChartsScreen> createState() => _ChartsScreenState();
}

class _ChartsScreenState extends State<ChartsScreen> {
  int _selectedDays = 7;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppLocalizations.of(context)!.charts),
          bottom: const MetricTabBar(),
        ),
        body: Consumer3<BloodSugarProvider, BloodPressureProvider,
            WeightProvider>(
          builder: (context, bsProvider, bpProvider, weightProvider, child) {
            return TabBarView(
              children: [
                _page(_buildBloodSugarCharts(bsProvider)),
                _page(_buildBloodPressureCharts(bpProvider)),
                _page(_buildWeightCharts(weightProvider)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _page(List<Widget> charts) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildTimeFilterCard(),
          const SizedBox(height: 16),
          ...charts,
        ],
      ),
    );
  }

  Widget _buildTimeFilterCard() {
    final localizations = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.timePeriod,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final days in [7, 14, 30, 90])
                ChoiceChip(
                  label: Text(localizations.daysShort(days)),
                  selected: _selectedDays == days,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _selectedDays = days),
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: _selectedDays == days
                        ? colors.onPrimaryContainer
                        : colors.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// Readings inside the selected period, oldest first.
  List<T> _inPeriod<T>(List<T> readings, DateTime Function(T) timestamp) {
    final start = DateTime.now().subtract(Duration(days: _selectedDays));
    return readings.where((r) => timestamp(r).isAfter(start)).toList()
      ..sort((a, b) => timestamp(a).compareTo(timestamp(b)));
  }

  Widget _card(String title, List<Widget> children) {
    return AppCard(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _noDataInPeriod() {
    return AppCard(
      child: Text(
        AppLocalizations.of(context)!.noDataForSelectedPeriod,
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _legend(Map<String, Color> entries) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 16,
        runSpacing: 4,
        children: [
          for (final entry in entries.entries)
            _LegendItem(color: entry.value, text: entry.key),
        ],
      ),
    );
  }

  Widget _statRow(List<_StatItem> items) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [for (final item in items) Expanded(child: item)],
    );
  }

  Widget _distributionRow(String label, int count, int total, Color color) {
    final share = count / total;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(flex: 4, child: Text(label)),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: LinearProgressIndicator(
              value: share,
              color: color,
              backgroundColor:
                  Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
          ),
          const SizedBox(width: 8),
          Text('$count (${(share * 100).toStringAsFixed(0)}%)'),
        ],
      ),
    );
  }

  // Blood sugar

  List<Widget> _buildBloodSugarCharts(BloodSugarProvider provider) {
    final localizations = AppLocalizations.of(context)!;
    if (provider.readings.isEmpty) {
      return [
        AppEmptyState(
          icon: Icons.water_drop_rounded,
          color: AppColors.glucose,
          title: localizations.noBloodSugarData,
          message: localizations.addReadingsToSeeCharts,
        ),
      ];
    }

    final readings = _inPeriod(provider.readings, (r) => r.timestamp);
    if (readings.isEmpty) return [_noDataInPeriod()];

    Color statusColor(double glucose) => glucoseStatus(glucose).color(context);
    final values = [for (final r in readings) r.glucose];
    final average = values.reduce((a, b) => a + b) / values.length;
    final highest = values.reduce((a, b) => a > b ? a : b);
    final lowest = values.reduce((a, b) => a < b ? a : b);
    int countOf(HealthStatus status) =>
        values.where((g) => glucoseStatus(g) == status).length;

    final typeCount = <ReadingType, int>{};
    for (final reading in readings) {
      typeCount[reading.type] = (typeCount[reading.type] ?? 0) + 1;
    }

    final low = HealthStatus.low.color(context);
    final normal = HealthStatus.normal.color(context);
    final high = HealthStatus.high.color(context);

    return [
      _card(localizations.glucoseTrend, [
        TrendChart(
          dates: [for (final r in readings) r.timestamp],
          series: [
            TrendSeries(
              values: values,
              color: AppColors.medication,
              dotColors: [for (final value in values) statusColor(value)],
              filled: true,
            ),
          ],
          referenceLines: {70: low, 180: high},
        ),
        _legend({
          localizations.lowRange: low,
          localizations.normalRange: normal,
          localizations.highRange: high,
        }),
      ]),
      _card(localizations.statisticsDays(_selectedDays), [
        _statRow([
          _StatItem(
            label: '${localizations.average} (mg/dL)',
            value: average.toStringAsFixed(1),
            color: statusColor(average),
          ),
          _StatItem(
            label: '${localizations.highest} (mg/dL)',
            value: highest.toStringAsFixed(0),
            color: statusColor(highest),
          ),
          _StatItem(
            label: '${localizations.lowest} (mg/dL)',
            value: lowest.toStringAsFixed(0),
            color: statusColor(lowest),
          ),
        ]),
        const SizedBox(height: 16),
        _statRow([
          _StatItem(
            label: localizations.lowReadings,
            value: '${countOf(HealthStatus.low)}',
            color: low,
          ),
          _StatItem(
            label: localizations.normalReadings,
            value: '${countOf(HealthStatus.normal)}',
            color: normal,
          ),
          _StatItem(
            label: localizations.highReadings,
            value: '${countOf(HealthStatus.high)}',
            color: high,
          ),
        ]),
      ]),
      _card(localizations.readingTypesDistribution, [
        for (final entry in typeCount.entries)
          _distributionRow(
            entry.key.getLocalizedDisplayName(context),
            entry.value,
            readings.length,
            _getTypeColor(entry.key),
          ),
      ]),
    ];
  }

  Color _getTypeColor(ReadingType type) {
    switch (type) {
      case ReadingType.fasting:
        return Colors.blue;
      case ReadingType.beforeMeal:
        return Colors.green;
      case ReadingType.afterMeal:
        return Colors.orange;
      case ReadingType.bedtime:
        return Colors.purple;
      case ReadingType.random:
        return Colors.grey;
    }
  }

  // Blood pressure

  List<Widget> _buildBloodPressureCharts(BloodPressureProvider provider) {
    final localizations = AppLocalizations.of(context)!;
    if (provider.readings.isEmpty) {
      return [
        AppEmptyState(
          icon: Icons.favorite_rounded,
          color: AppColors.bloodPressure,
          title: localizations.noBloodPressureData,
          message: localizations.addReadingsToSeeCharts,
        ),
      ];
    }

    final readings = _inPeriod(provider.readings, (r) => r.timestamp);
    if (readings.isEmpty) return [_noDataInPeriod()];

    final systolic = [for (final r in readings) r.systolic.toDouble()];
    final diastolic = [for (final r in readings) r.diastolic.toDouble()];
    double averageOf(List<double> values) =>
        values.reduce((a, b) => a + b) / values.length;

    final categoryCount = <BloodPressureCategory, int>{};
    for (final reading in readings) {
      categoryCount[reading.category] =
          (categoryCount[reading.category] ?? 0) + 1;
    }
    int countOf(List<BloodPressureCategory> categories) => categories.fold(
        0, (sum, category) => sum + (categoryCount[category] ?? 0));

    return [
      _card(localizations.bloodPressureTrend, [
        TrendChart(
          dates: [for (final r in readings) r.timestamp],
          series: [
            TrendSeries(values: systolic, color: AppColors.bloodPressure),
            TrendSeries(values: diastolic, color: AppColors.medication),
          ],
        ),
        _legend({
          localizations.systolic: AppColors.bloodPressure,
          localizations.diastolic: AppColors.medication,
        }),
      ]),
      _card(localizations.bloodPressureStatistics, [
        _statRow([
          _StatItem(
            label: localizations.avgSystolic,
            value: averageOf(systolic).toStringAsFixed(0),
            color: AppColors.bloodPressure,
          ),
          _StatItem(
            label: localizations.avgDiastolic,
            value: averageOf(diastolic).toStringAsFixed(0),
            color: AppColors.medication,
          ),
        ]),
        const SizedBox(height: 16),
        _statRow([
          _StatItem(
            label: localizations.normal,
            value: '${countOf([BloodPressureCategory.normal])}',
            color: HealthStatus.normal.color(context),
          ),
          _StatItem(
            label: localizations.elevated,
            value: '${countOf([BloodPressureCategory.elevated])}',
            color: HealthStatus.elevated.color(context),
          ),
          _StatItem(
            label: localizations.high,
            value: '${countOf([
                  BloodPressureCategory.stage1High,
                  BloodPressureCategory.stage2High,
                  BloodPressureCategory.crisis,
                ])}',
            color: HealthStatus.veryHigh.color(context),
          ),
        ]),
      ]),
      _card(localizations.bloodPressureCategories, [
        for (final entry in categoryCount.entries)
          _distributionRow(
            entry.key.getLocalizedName(context),
            entry.value,
            readings.length,
            categoryStatus(entry.key).color(context),
          ),
      ]),
    ];
  }

  // Weight

  List<Widget> _buildWeightCharts(WeightProvider provider) {
    final localizations = AppLocalizations.of(context)!;
    if (provider.readings.isEmpty) {
      return [
        AppEmptyState(
          icon: Icons.monitor_weight_rounded,
          color: AppColors.weight,
          title: localizations.noWeightData,
          message: localizations.addReadingsToSeeCharts,
        ),
      ];
    }

    final readings = _inPeriod(provider.readings, (r) => r.timestamp);
    if (readings.isEmpty) return [_noDataInPeriod()];

    final unit = provider.getMostCommonUnit() ?? WeightUnit.kg;
    final values = [
      for (final r in readings)
        unit == WeightUnit.kg ? r.weightInKg : r.weightInLbs,
    ];
    final average = values.reduce((a, b) => a + b) / values.length;
    final minimum = values.reduce((a, b) => a < b ? a : b);
    final maximum = values.reduce((a, b) => a > b ? a : b);
    String withUnit(String label) => '$label (${unit.displayName})';

    return [
      _card(withUnit(localizations.weightTrend), [
        TrendChart(
          dates: [for (final r in readings) r.timestamp],
          series: [
            TrendSeries(values: values, color: AppColors.weight, filled: true),
          ],
        ),
      ]),
      _card(localizations.weightStatistics, [
        _statRow([
          _StatItem(
            label: withUnit(localizations.average),
            value: average.toStringAsFixed(1),
          ),
          _StatItem(
            label: withUnit(localizations.change),
            value: formatChange(values.last - values.first),
          ),
        ]),
        const SizedBox(height: 16),
        _statRow([
          _StatItem(
            label: withUnit(localizations.minWeight),
            value: minimum.toStringAsFixed(1),
          ),
          _StatItem(
            label: withUnit(localizations.maxWeight),
            value: maximum.toStringAsFixed(1),
          ),
        ]),
      ]),
    ];
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const _LegendItem({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(fontSize: 12),
          ),
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;

  const _StatItem({required this.label, required this.value, this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              color: color ?? theme.colorScheme.onSurface,
            ),
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
