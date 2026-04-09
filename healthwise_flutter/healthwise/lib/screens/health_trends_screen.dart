// ─────────────────────────────────────────────
// health_trends_screen.dart
// Displays health trend data using fl_chart:
//   - Bar chart: yearly health app usage
//   - Pie chart: disease distribution
//   - Key insights list
// ─────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../constants/app_constants.dart';
import '../services/local_data.dart';
import '../widgets/feature_card.dart';

class HealthTrendsScreen extends StatelessWidget {
  const HealthTrendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Trends'),
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Bar Chart ──────────────────────
            const Text('Health App Usage (2020–2024)',
                style: AppTextStyles.heading3),
            const SizedBox(height: AppSpacing.sm),
            InfoCard(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: SizedBox(
                height: 220,
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: 100,
                    // ✅ FIXED: removed tooltipRoundedRadius (removed in fl_chart 1.x)
                    barTouchData: BarTouchData(
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, groupIndex, rod, rodIndex) =>
                            BarTooltipItem(
                              '${rod.toY.toInt()}%',
                              const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                      ),
                    ),
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, _) {
                            final data = LocalData.barChartData;
                            if (value.toInt() < data.length) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  data[value.toInt()]['year'],
                                  style: AppTextStyles.bodySmall,
                                ),
                              );
                            }
                            return const SizedBox();
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 36,
                          getTitlesWidget: (value, _) => Text(
                            '${value.toInt()}%',
                            style: AppTextStyles.bodySmall,
                          ),
                        ),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      getDrawingHorizontalLine: (_) => const FlLine(
                        color: AppColors.divider,
                        strokeWidth: 1,
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    barGroups:
                    LocalData.barChartData.asMap().entries.map((e) {
                      final color = e.key % 2 == 0
                          ? AppColors.primary
                          : AppColors.accent;
                      return BarChartGroupData(
                        x: e.key,
                        barRods: [
                          BarChartRodData(
                            toY: (e.value['value'] as double),
                            color: color,
                            width: 28,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(6),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // ── Pie Chart ──────────────────────
            const Text('Condition Distribution',
                style: AppTextStyles.heading3),
            const SizedBox(height: AppSpacing.sm),
            InfoCard(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  SizedBox(
                    height: 160,
                    width: 160,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 3,
                        centerSpaceRadius: 40,
                        sections: LocalData.pieChartData.map((d) {
                          return PieChartSectionData(
                            value: d['value'],
                            color: Color(d['color']),
                            radius: 50,
                            title: '${d['value'].toInt()}%',
                            titleStyle: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  // Legend
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: LocalData.pieChartData.map((d) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                color: Color(d['color']),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${d['label']} – ${d['value'].toInt()}%',
                              style: AppTextStyles.bodySmall,
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // ── Key Insights ───────────────────
            InfoCard(
              title: 'Key Insights',
              child: Column(
                children: LocalData.keyInsights.map((insight) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle,
                            color: AppColors.accent, size: 18),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(insight, style: AppTextStyles.body),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}