import 'package:flutter/material.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../theme/app_theme.dart';

/// The Sugar / Pressure / Weight selector used by Health and Charts.
class MetricTabBar extends StatelessWidget implements PreferredSizeWidget {
  const MetricTabBar({super.key, this.controller});

  final TabController? controller;

  @override
  Size get preferredSize => const Size.fromHeight(48);

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    Tab tab(IconData icon, Color color, String label) => Tab(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Flexible(
                child: Text(label, overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
        );

    return TabBar(
      controller: controller,
      labelPadding: const EdgeInsets.symmetric(horizontal: 4),
      tabs: [
        tab(Icons.water_drop_rounded, AppColors.glucose,
            localizations.sugarShort),
        tab(Icons.favorite_rounded, AppColors.bloodPressure,
            localizations.pressureShort),
        tab(Icons.monitor_weight_rounded, AppColors.weight,
            localizations.weight),
      ],
    );
  }
}
