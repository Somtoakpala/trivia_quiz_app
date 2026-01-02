import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class CircularPercent extends StatelessWidget {
  final double percent; // 0.0 - 1.0 (e.g., 0.6 for 60%)
  final double size;

  const CircularPercent({
    super.key,
    required this.percent,
    this.size = 100,
  });

  // Function to determine color based on percentage
  Color getColor() {
    final value = percent * 100;
    if (value >= 80) {
      return Colors.green; // 80–100%
    } else if (value >= 60) {
      return Colors.blue; // 60–79%
    } else if (value >= 40) {
      return Colors.yellow.shade700; // 40–59%
    } else {
      return Colors.red; // 0–39%
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
color: Colors.white,
shape: BoxShape.circle

      ),
      child: CircularPercentIndicator(
        radius: size / 2,
        lineWidth: 10,
        percent: percent.clamp(0.0, 1.0),
        progressColor: getColor(),
        backgroundColor: Colors.grey.shade200,
        circularStrokeCap: CircularStrokeCap.round,
        center: Text(
          "${(percent * 100).toInt()}%",
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
