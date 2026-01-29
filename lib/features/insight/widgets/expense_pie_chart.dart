import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:recheck/models/expense.dart';
import 'package:recheck/utils/formatter.dart';

class ExpensePieChart extends StatefulWidget {
  final Map<ExpenseCategory, double> data;

  const ExpensePieChart({super.key, required this.data});

  @override
  State<ExpensePieChart> createState() => _ExpensePieChartState();
}

class _ExpensePieChartState extends State<ExpensePieChart> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final totalSpending = widget.data.values.fold(
      0.0,
      (sum, item) => sum + item,
    );
    final hasData = widget.data.isNotEmpty && totalSpending > 0;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(top: 16),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pengeluaran Bulanan Ini',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 4),
          Text("Total : ${amountFormat.format(totalSpending)}"),
          SizedBox(height: 8),
          SizedBox(
            height: 200,
            child: !hasData
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.pie_chart_outline,
                          size: 64,
                          color: Colors.grey.shade300,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Belum ada pengeluaran',
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Belum ada data bulan ini',
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  )
                : PieChart(
                    PieChartData(
                      pieTouchData: PieTouchData(
                        touchCallback: (event, response) {
                          setState(() {
                            if (!event.isInterestedForInteractions ||
                                response == null ||
                                response.touchedSection == null) {
                              touchedIndex = -1;
                              return;
                            }
                            touchedIndex =
                                response.touchedSection!.touchedSectionIndex;
                          });
                        },
                      ),
                      sectionsSpace: 2,
                      centerSpaceRadius: 40,
                      sections: _generateSections(widget.data, totalSpending),
                    ),
                  ),
          ),
          if (hasData) ...[SizedBox(height: 8), _buildLegend(widget.data)],
        ],
      ),
    );
  }

  List<PieChartSectionData> _generateSections(
    Map<ExpenseCategory, double> data,
    double total,
  ) {
    return data.entries.map((entry) {
      final category = entry.key;
      final amount = entry.value;
      final percentage = (amount / total * 100).toStringAsFixed(1);

      return PieChartSectionData(
        color: category.color,
        value: amount,
        title: '$percentage%',
        radius: 50.0,
        titleStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      );
    }).toList();
  }

  Widget _buildLegend(Map<ExpenseCategory, double> data) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: data.keys.map((category) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: category.color,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                category.label,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(width: 8),
              Text(
                amountFormat.format(data[category]),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
