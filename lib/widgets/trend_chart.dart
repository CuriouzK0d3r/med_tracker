import 'dart:math' as math;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'formatting.dart';

class TrendSeries {
  const TrendSeries({
    required this.values,
    required this.color,
    this.dotColors,
    this.filled = false,
  });

  final List<double> values;
  final Color color;
  final List<Color>? dotColors;
  final bool filled;
}

/// A line chart of readings in time order, one point per reading.
class TrendChart extends StatelessWidget {
  const TrendChart({
    super.key,
    required this.dates,
    required this.series,
    this.referenceLines = const {},
  });

  final List<DateTime> dates;
  final List<TrendSeries> series;

  /// Dashed horizontal lines, as y value to color.
  final Map<double, Color> referenceLines;

  /// A round step (1, 2, 5 × 10ⁿ) giving about four gridlines.
  static double niceInterval(double range) {
    if (range <= 0) return 1;
    final rough = range / 4;
    final magnitude =
        math.pow(10, (math.log(rough) / math.ln10).floor()).toDouble();
    for (final step in [1, 2, 5]) {
      if (step * magnitude >= rough) return step * magnitude;
    }
    return 10 * magnitude;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final labelStyle = TextStyle(fontSize: 10, color: colors.onSurfaceVariant);

    final all = [
      for (final line in series) ...line.values,
      ...referenceLines.keys,
    ];
    final low = all.reduce(math.min);
    final high = all.reduce(math.max);
    final yStep = niceInterval(high - low);
    // Snap to gridlines so edge labels never sit on top of each other.
    var minY = (low / yStep).floor() * yStep;
    var maxY = (high / yStep).ceil() * yStep;
    if (minY == maxY) {
      minY -= yStep;
      maxY += yStep;
    }
    final xStep = math.max(1, (dates.length / 5).ceil());

    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          minY: minY,
          maxY: maxY,
          minX: dates.length == 1 ? -1 : 0,
          maxX: dates.length == 1 ? 1 : dates.length - 1,
          gridData: FlGridData(
            drawVerticalLine: false,
            horizontalInterval: yStep,
            getDrawingHorizontalLine: (_) =>
                FlLine(color: colors.outlineVariant, strokeWidth: 1),
          ),
          borderData: FlBorderData(
            border: Border.all(color: colors.outlineVariant),
          ),
          titlesData: FlTitlesData(
            rightTitles: const AxisTitles(),
            topTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: yStep,
                reservedSize: 40,
                getTitlesWidget: (value, meta) => SideTitleWidget(
                  axisSide: meta.axisSide,
                  child: Text(formatInput(value), style: labelStyle),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: xStep.toDouble(),
                reservedSize: 30,
                getTitlesWidget: (value, meta) {
                  final index = value.round();
                  if (value != index ||
                      index < 0 ||
                      index >= dates.length ||
                      index % xStep != 0) {
                    return const SizedBox.shrink();
                  }
                  return SideTitleWidget(
                    axisSide: meta.axisSide,
                    child: Text(
                      formatShortDate(context, dates[index]),
                      style: labelStyle,
                    ),
                  );
                },
              ),
            ),
          ),
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              for (final line in referenceLines.entries)
                HorizontalLine(
                  y: line.key,
                  color: line.value.withValues(alpha: 0.6),
                  strokeWidth: 2,
                  dashArray: [5, 5],
                ),
            ],
          ),
          lineBarsData: [
            for (final line in series)
              LineChartBarData(
                spots: [
                  for (final (index, value) in line.values.indexed)
                    FlSpot(index.toDouble(), value),
                ],
                color: line.color,
                barWidth: 2.5,
                belowBarData: BarAreaData(
                  show: line.filled,
                  color: line.color.withValues(alpha: 0.1),
                ),
                dotData: FlDotData(
                  getDotPainter: (spot, percent, bar, index) =>
                      FlDotCirclePainter(
                    radius: 4,
                    color: line.dotColors?[index] ?? line.color,
                    strokeWidth: 2,
                    strokeColor: colors.surface,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
