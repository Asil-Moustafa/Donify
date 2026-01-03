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
    List<Color> colors,
  ) {
    final total = data.values.fold(0.0, (a, b) => a + b);

    return List.generate(Category.values.length, (index) {
      final category = Category.values[index];
      final value = data[category] ?? 0;
      final percentage = total == 0 ? 0 : (value / total) * 100;

      return PieChartSectionData(
        value: value,
        title: '${percentage.toStringAsFixed(1)}%',
        color: colors[index % colors.length],
        radius: 55,
        titleStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    });
  }

  Widget _buildLegend(List<Color> colors) {
    return Wrap(
      spacing: 10,
      runSpacing: 5,
      children: List.generate(Category.values.length, (index) {
        final category = Category.values[index];
        return Chip(
          avatar: CircleAvatar(
            backgroundColor: colors[index % colors.length],
            radius: 6,
          ),
          label: Text(category.name),
          backgroundColor: Colors.grey.shade100,
        );
      }),
    );
  }

  Widget _buildChartBlock(
    String title,
    Map<Category, double> data,
    List<Color> colors,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          textAlign: TextAlign.left,
        ),
        SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sections: _buildPieSections(data, colors),
              sectionsSpace: 2,
              centerSpaceRadius: 40,
            ),
          ),
        ),
        SizedBox(height: 12),
        _buildLegend(colors),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final donationColors = [
      Colors.blue.shade600,
      Colors.blue.shade400,
      Colors.blue.shade200,
      Colors.indigo.shade300,
      Colors.indigo.shade100,
    ];

    final requestColors = [
      Colors.green.shade600,
      Colors.green.shade400,
      Colors.green.shade200,
      Colors.teal.shade300,
      Colors.teal.shade100,
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildChartBlock(
            "Donations by Category:",
            donationPercents,
            donationColors,
          ),
          const SizedBox(height: 30),
          _buildChartBlock(
            "Requests by Category:",
            requestPercents,
            requestColors,
          ),
        ],
      ),
    );
  }
}
