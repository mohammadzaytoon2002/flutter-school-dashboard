import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:ui';
import 'package:flutter_animate/flutter_animate.dart';

// --- Placeholder classes to make this file self-contained ---
// These are placeholders for the `AttendanceScreen` dependencies.
class UserRole {
  static const String student = 'student';
  static const String teacher = 'teacher';
  static const String admin = 'admin';
}

class AttendanceCharts extends StatelessWidget {
  final AnimationController chartController;
  final String userRole;
  const AttendanceCharts(
      {super.key, required this.chartController, required this.userRole});

  @override
  Widget build(BuildContext context) {
    // Only display the chart for the admin role
    if (userRole != UserRole.admin) {
      return Container(); // Return an empty container if the user is not an admin.
    }

    return Column(
      children: [
        AnimatedChart(animationController: chartController),
        const SizedBox(height: 16),
        // Add a title or other chart-related widgets here
      ],
    );
  }
}

class AnimatedChart extends StatelessWidget {
  final AnimationController animationController;

  const AnimatedChart({
    super.key,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        return LineChart(
          LineChartData(
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              horizontalInterval: 20,
              getDrawingHorizontalLine: (value) {
                return FlLine(
                  color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                  strokeWidth: 1,
                );
              },
            ),
            titlesData: FlTitlesData(
              show: true,
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  interval: 1,
                  getTitlesWidget: (double value, TitleMeta meta) {
                    const style = TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    );
                    Widget text;
                    switch (value.toInt()) {
                      case 1:
                        text = const Text('يناير', style: style);
                        break;
                      case 2:
                        text = const Text('فبراير', style: style);
                        break;
                      case 3:
                        text = const Text('مارس', style: style);
                        break;
                      case 4:
                        text = const Text('أبريل', style: style);
                        break;
                      case 5:
                        text = const Text('مايو', style: style);
                        break;
                      case 6:
                        text = const Text('يونيو', style: style);
                        break;
                      default:
                        text = const Text('', style: style);
                        break;
                    }
                    return SideTitleWidget(
                      meta:
                          meta, // Corrected: Added the required 'meta' parameter
                      child: text,
                    );
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: 20,
                  reservedSize: 40,
                  getTitlesWidget: (double value, TitleMeta meta) {
                    return Text(
                      value.toInt().toString(),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    );
                  },
                ),
              ),
            ),
            borderData: FlBorderData(
              show: false,
            ),
            minX: 0,
            maxX: 6,
            minY: 0,
            maxY: 100,
            lineBarsData: [
              LineChartBarData(
                spots: _generateSpots(animationController.value),
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                  ],
                ),
                barWidth: 3,
                isStrokeCapRound: true,
                dotData: FlDotData(
                  show: true,
                  getDotPainter: (spot, percent, barData, index) {
                    return FlDotCirclePainter(
                      radius: 4,
                      color: Theme.of(context).colorScheme.primary,
                      strokeWidth: 2,
                      strokeColor: Colors.white,
                    );
                  },
                ),
                belowBarData: BarAreaData(
                  show: true,
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Theme.of(context).colorScheme.primary.withOpacity(0.3),
                      Theme.of(context).colorScheme.primary.withOpacity(0.0),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<FlSpot> _generateSpots(double animationValue) {
    final targetSpots = [
      const FlSpot(0, 0),
      const FlSpot(1, 75),
      const FlSpot(2, 85),
      const FlSpot(3, 80),
      const FlSpot(4, 90),
      const FlSpot(5, 95),
      const FlSpot(6, 88),
    ];

    return targetSpots.map((spot) {
      return FlSpot(
        spot.x,
        spot.y * animationValue,
      );
    }).toList();
  }
}
