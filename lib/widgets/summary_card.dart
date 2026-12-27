import 'package:flutter/material.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import 'app_widgets.dart';

/// The seven-day summary shown above each reading list.
class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.icon,
    required this.color,
    required this.metrics,
  });

  final IconData icon;
  final Color color;
  final List<MetricValue> metrics;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconChip(icon: icon, color: color),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.sevenDaySummary,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              for (final (index, metric) in metrics.indexed) ...[
                if (index > 0)
                  Container(
                    width: 1,
                    height: 40,
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                Expanded(child: metric),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
