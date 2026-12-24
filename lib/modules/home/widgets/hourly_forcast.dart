import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:garibook_test_app/core/data/current_model.dart';
import 'package:garibook_test_app/core/utils/app_colors.dart';
import 'package:garibook_test_app/core/utils/app_theme.dart';
import 'package:intl/intl.dart';

class HourlyForcast extends StatelessWidget {
  const HourlyForcast({super.key, required this.current});
  final CurrentModel? current;

  @override
  Widget build(BuildContext context) {
    final times = current?.hourly?.time ?? [];
    final temps = current?.hourly?.temperature2m ?? [];
    final unit = current?.hourlyUnits?.temperature2m ?? '°C';

    // "Now" at the selected location, not on the phone
    final now = DateTime.now().toUtc().add(
      Duration(seconds: current?.utcOffsetSeconds ?? 0),
    );
    final thisHour = DateTime.utc(now.year, now.month, now.day, now.hour);

    final items = <({DateTime time, double temp})>[];
    for (var i = 0; i < min(times.length, temps.length); i++) {
      final time = DateTime.parse('${times[i]}Z');
      if (time.day == now.day &&
          time.month == now.month &&
          !time.isBefore(thisHour)) {
        items.add((time: time, temp: temps[i]));
      }
    }

    if (items.isEmpty) return const SizedBox.shrink();

    final values = items.map((e) => e.temp);

    return Card(
      elevation: 3,
      margin: const EdgeInsets.all(12),
      clipBehavior: Clip.antiAlias,
      child: Container(
        height: 240,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          // gradient: AppColors.backgroundGradent
          //  color: Colors.white.withValues(alpha: 0.08),
          color: context.color.surface
          ),
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: max(constraints.maxWidth, items.length * 60.0),
              child: LineChart(
                LineChartData(
                  minX: -0.5,
                  maxX: items.length - 0.5,
                  minY: values.reduce(min) - 2,
                  maxY: values.reduce(max) + 2,
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  lineTouchData: const LineTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(),
                    rightTitles: const AxisTitles(),
                    topTitles: const AxisTitles(),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        reservedSize: 48,
                        getTitlesWidget: (value, meta) {
                          final i = value.toInt();
                          if (value != i || i < 0 || i >= items.length) {
                            return const SizedBox.shrink();
                          }
                          final item = items[i];
                          return SideTitleWidget(
                            meta: meta,
                            child: Text(
                              '${DateFormat('h a').format(item.time)}\n'
                              '${item.temp.round()}$unit',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: context.color.primary,
                                fontSize: 12,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: [
                        for (var i = 0; i < items.length; i++)
                          FlSpot(i.toDouble(), items[i].temp),
                      ],
                      isCurved: true,
                      preventCurveOverShooting: true,
                      color: context.color.primary,
                      barWidth: 3,
                      belowBarData: BarAreaData(
                        show: true,
                        color: context.color.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

