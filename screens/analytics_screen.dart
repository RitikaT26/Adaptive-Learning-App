import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsScreen extends StatelessWidget {
    final List<double> scores = [40, 60, 80, 70, 90];

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title: Text("Analytics")),
            body: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                    children: [
                        Text("Progress Over Time", style: TextStyle(fontSize: 18)),
                        SizedBox(height: 20),

                        Expanded(
                            child: LineChart(
                                LineChartData(
                                    lineBarsData: [
                                        LineChartBarData(
                                            spots: [
                                                FlSpot(0, 40),
                                                FlSpot(1, 60),
                                                FlSpot(2, 80),
                                                FlSpot(3, 70),
                                                FlSpot(4, 90),
                                            ],
                                            isCurved: true,
                                        )
                                    ],
                                ),
                            ),
                        ),
                    ],
                ),
            ),
        );
    }
}