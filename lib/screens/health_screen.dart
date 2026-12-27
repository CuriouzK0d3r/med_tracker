import 'package:flutter/material.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import '../widgets/forms/glucose_dialog.dart';
import '../widgets/forms/pressure_dialog.dart';
import '../widgets/forms/weight_dialog.dart';
import '../widgets/metric_tab_bar.dart';
import 'blood_pressure_screen.dart';
import 'blood_sugar_screen.dart';
import 'weight_screen.dart';

/// Sugar, pressure and weight logs behind one navigation tab.
class HealthScreen extends StatefulWidget {
  const HealthScreen({super.key});

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen>
    with SingleTickerProviderStateMixin {
  late final _tabs = TabController(length: 3, vsync: this);

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  void _addReading() {
    switch (_tabs.index) {
      case 0:
        showGlucoseDialog(context);
      case 1:
        showPressureDialog(context);
      case 2:
        showWeightDialog(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.health),
        bottom: MetricTabBar(controller: _tabs),
      ),
      body: TabBarView(
        controller: _tabs,
        children: const [
          BloodSugarView(),
          BloodPressureView(),
          WeightView(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addReading,
        child: const Icon(Icons.add),
      ),
    );
  }
}
