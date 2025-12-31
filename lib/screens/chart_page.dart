import 'package:donify/models/donation.dart';
import 'package:donify/models/request.dart';
import 'package:donify/widgets/statistics_chart.dart';
import 'package:flutter/material.dart';

class ChartPage extends StatelessWidget {
  const ChartPage({super.key, required this.donations, required this.requests});
  final List<Donation> donations;
  final List<Request> requests;

  Map<Category, double> _calculatePercentages(List items) {
    final Map<Category, int> counts = {};
    for (var item in items) {
      counts[item.category] = (counts[item.category] ?? 0) + 1;
    }
    final total = items.length;
    return counts.map((cat, count) => MapEntry(cat, (count / total) * 100));
  }

  @override
  Widget build(BuildContext context) {
    final donationPercents = _calculatePercentages(donations);
    final requestPercents = _calculatePercentages(requests);

    return Scaffold(
      appBar: AppBar(title: Text('Statistics')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: StatisticsChart(
          donationPercents: donationPercents,
          requestPercents: requestPercents,
        ),
      ),
    );
  }
}
