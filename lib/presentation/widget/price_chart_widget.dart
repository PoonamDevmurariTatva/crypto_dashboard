import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PriceChartWidget extends StatefulWidget {
  final List<double> chartValues; // dynamic list from API

  const PriceChartWidget({super.key, required this.chartValues});

  @override
  State<PriceChartWidget> createState() => _PriceChartWidgetState();
}

class _PriceChartWidgetState extends State<PriceChartWidget> {
  int selectedIndex = 0;
  int touchedIndex = -1;

  final ranges = ["Today", "1 w", "1 m", "3 m", "1 y"];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _rangeTabs(),
        const SizedBox(height: 10),
        SizedBox(
          height: 260,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: LineChart(
              _chartData(),
            ),
          ),
        )
      ],
    );
  }

  // -------------------------------
  // Range Tabs Row
  // -------------------------------
  Widget _rangeTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(ranges.length, (index) {
        bool isSelected = index == selectedIndex;

        return GestureDetector(
          onTap: () => setState(() => selectedIndex = index),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? Colors.black : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              ranges[index],
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }),
    );
  }

  // -------------------------------
  // Chart Data
  // -------------------------------
  LineChartData _chartData() {
    return LineChartData(
      minY: 50,
      maxY: 500,
      gridData: FlGridData(
        show: true,
        horizontalInterval: 100,
        verticalInterval: 1,
        getDrawingHorizontalLine: (_) =>
            FlLine(color: Colors.grey.withOpacity(0.2), strokeWidth: 1),
        getDrawingVerticalLine: (_) =>
            FlLine(color: Colors.grey.withOpacity(0.1), strokeWidth: 1),
      ),

      // Y-Axis Labels ($50–$500)
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 100,
            getTitlesWidget: (value, _) => Text("\$${value.toInt()}",
                style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 1,
            getTitlesWidget: (value, _) {
              final labels = [
                "10:00",
                "10:20",
                "10:40",
                "11:00",
                "11:20",
                "11:40",
                "12:00",
                "12:20"
              ];

              if (value.toInt() < labels.length) {
                return Text(
                  labels[value.toInt()],
                  style: const TextStyle(fontSize: 12),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),

      lineBarsData: [
        LineChartBarData(
          isCurved: true,
          spots: List.generate(
            widget.chartValues.length,
                (i) => FlSpot(i.toDouble(), widget.chartValues[i]),
          ),
          color: Colors.green,
          barWidth: 3,
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                Colors.green.withOpacity(0.3),
                Colors.green.withOpacity(0.05),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          dotData: FlDotData(show: true),
        )
      ],

      lineTouchData: LineTouchData(
        enabled: true,
        handleBuiltInTouches: true,
        touchTooltipData: LineTouchTooltipData(
          // tooltipBgColor: Colors.white,
          tooltipBorderRadius: BorderRadius.circular(12),
          getTooltipItems: (touchedSpots) {
            return touchedSpots.map((spot) {
              return LineTooltipItem(
                "\$ ${spot.y.toStringAsFixed(2)}\n10:40 PM",
                const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 14),
              );
            }).toList();
          },
        ),
      ),
    );
  }
}
