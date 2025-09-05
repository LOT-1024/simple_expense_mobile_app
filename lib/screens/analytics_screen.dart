import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../providers/expense_provider.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  AnalyticsScreenState createState() => AnalyticsScreenState();
}

class AnalyticsScreenState extends State<AnalyticsScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Analytics'),
        backgroundColor: Colors.teal,
        bottom: TabBar(
          controller: TabController(length: 2, vsync: Scaffold.of(context)),
          tabs: [
            Tab(text: 'Categories'),
            Tab(text: 'Trends'),
          ],
          onTap: (index) => setState(() => _selectedTab = index),
        ),
      ),
      body: Consumer<ExpenseProvider>(
        builder: (context, provider, child) {
          if (provider.expenses.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.analytics, size: 80, color: Colors.grey.shade400),
                  SizedBox(height: 16),
                  Text(
                    'No data to analyze',
                    style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add some expenses to see charts',
                    style: TextStyle(color: Colors.grey.shade500),
                  ),
                ],
              ),
            );
          }

          return _selectedTab == 0
              ? _buildCategoryChart(provider)
              : _buildTrendChart(provider);
        },
      ),
    );
  }

  Widget _buildCategoryChart(ExpenseProvider provider) {
    final categoryTotals = provider.categoryTotals;
    final colors = [
      Colors.orange,
      Colors.blue,
      Colors.purple,
      Colors.red,
      Colors.pink,
      Colors.green,
      Colors.grey,
    ];

    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          SizedBox(
            height: 300,
            child: PieChart(
              PieChartData(
                sections: categoryTotals.entries.map((entry) {
                  final index = provider.categories.indexOf(entry.key);
                  return PieChartSectionData(
                    color: colors[index % colors.length],
                    value: entry.value,
                    title: '\$${entry.value.toStringAsFixed(0)}',
                    radius: 100,
                    titleStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  );
                }).toList(),
                borderData: FlBorderData(show: false),
                sectionsSpace: 2,
                centerSpaceRadius: 40,
              ),
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: categoryTotals.entries.map((entry) {
                final index = provider.categories.indexOf(entry.key);
                return ListTile(
                  leading: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: colors[index % colors.length],
                      shape: BoxShape.circle,
                    ),
                  ),
                  title: Text(entry.key),
                  trailing: Text(
                    '\$${entry.value.toStringAsFixed(2)}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendChart(ExpenseProvider provider) {
    // Group expenses by date for the last 30 days
    final now = DateTime.now();
    final thirtyDaysAgo = now.subtract(Duration(days: 30));

    Map<DateTime, double> dailyTotals = {};

    for (var expense in provider.expenses) {
      if (expense.date.isAfter(thirtyDaysAgo)) {
        final date = DateTime(
          expense.date.year,
          expense.date.month,
          expense.date.day,
        );
        dailyTotals[date] = (dailyTotals[date] ?? 0) + expense.amount;
      }
    }

    final spots = dailyTotals.entries.map((entry) {
      final daysSince = entry.key.difference(thirtyDaysAgo).inDays.toDouble();
      return FlSpot(daysSince, entry.value);
    }).toList();

    spots.sort((a, b) => a.x.compareTo(b.x));

    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Spending Trend (Last 30 Days)',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 300,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: true),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final date = thirtyDaysAgo.add(
                          Duration(days: value.toInt()),
                        );
                        return Text(
                          DateFormat('MM/dd').format(date),
                          style: TextStyle(fontSize: 10),
                        );
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '\$${value.toInt()}',
                          style: TextStyle(fontSize: 10),
                        );
                      },
                    ),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: true),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: Colors.teal,
                    barWidth: 3,
                    dotData: FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      color: Colors.teal.withValues(alpha: 0.3), // ✅ new API
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
