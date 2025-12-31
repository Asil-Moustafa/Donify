import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:donify/models/donation.dart'; // adjust if needed

class StatisticsChart extends StatelessWidget {
  final Map<Category, double> donationPercents;
  final Map<Category, double> requestPercents;

  const StatisticsChart({
    super.key,
    required this.donationPercents,
    required this.requestPercents,
  });
  List<PieChartSectionData> _buildPieSections(
    Map<Category, double> data,
    Color baseColor,
  ) {
    final total = data.values.fold(0.0, (a, b) => a + b);
    final colors = [
      baseColor,
      baseColor.withOpacity(0.8),
      baseColor.withOpacity(0.6),
      baseColor.withOpacity(0.4),
      baseColor.withOpacity(0.2),
    ];

    return List.generate(Category.values.length, (index) {
      final category = Category.values[index];
      final value = data[category] ?? 0;
      final percentage = total == 0 ? 0 : (value / total) * 100;

      return PieChartSectionData(
        value: value,
        title: '${percentage.toStringAsFixed(1)}%',
        color: colors[index % colors.length],
        radius: 60,
        titleStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    });
  }

  Widget _buildLegend(Map<Category, double> data, Color baseColor) {
    final colors = [
      baseColor,
      baseColor.withOpacity(0.8),
      baseColor.withOpacity(0.6),
      baseColor.withOpacity(0.4),
      baseColor.withOpacity(0.2),
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Wrap(
        spacing: 12,
        runSpacing: 8,
        children: List.generate(Category.values.length, (index) {
          final category = Category.values[index];
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                color: colors[index % colors.length],
              ),
              SizedBox(width: 4),
              Text(category.name),
            ],
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Donations by Category',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          SizedBox(
            height: 250,
            child: PieChart(
              PieChartData(
                sections: _buildPieSections(donationPercents, Colors.green),
                sectionsSpace: 2,
                centerSpaceRadius: 40,
              ),
            ),
          ),
          _buildLegend(donationPercents, Colors.green),
          SizedBox(height: 32),
          Text(
            'Requests by Category',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          SizedBox(
            height: 250,
            child: PieChart(
              PieChartData(
                sections: _buildPieSections(requestPercents, Colors.blue),
                sectionsSpace: 2,
                centerSpaceRadius: 40,
              ),
            ),
          ),
          _buildLegend(requestPercents, Colors.blue),
        ],
      ),
    );
  }
}
