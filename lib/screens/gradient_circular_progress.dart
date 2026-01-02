import 'package:flutter/material.dart';

class GradientCircularProgress extends StatelessWidget {
  final double progress;
  final List<Color> gradientColors;
  final Color backgroundColor;
  final double strokeWidth;

  const GradientCircularProgress({
    super.key,
    required this.progress,
    required this.gradientColors,
    this.backgroundColor = Colors.grey,
    this.strokeWidth = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      height: 100,
      child: CircularProgressIndicator(
        value: progress,
        backgroundColor: backgroundColor,
        strokeWidth: strokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(
          _getColorForProgress(progress, gradientColors),
        ),
      ),
    );
  }

  Color _getColorForProgress(double progress, List<Color> colors) {
    if (colors.isEmpty) return Colors.blue;
    if (colors.length == 1) return colors.first;
    
    final segment = 1.0 / (colors.length - 1);
    final index = (progress / segment).floor();
    
    if (index >= colors.length - 1) return colors.last;
    
    final localProgress = (progress - index * segment) / segment;
    return Color.lerp(colors[index], colors[index + 1], localProgress)!;
  }
}

// Usage
