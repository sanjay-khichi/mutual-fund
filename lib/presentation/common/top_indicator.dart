import 'package:flutter/material.dart';
import 'colors.dart';
import 'themes.dart';

class TopIndicator extends Decoration {
  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _TopIndicatorBox();
  }
}

class _TopIndicatorBox extends BoxPainter {
  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration cfg) {
    Paint paint = Paint()
      ..color = setColor(light: lightPrimary, dark: darkPrimary)
      ..strokeWidth = 5
      ..isAntiAlias = true;

    const double indicatorWidth = 60.0; // Set the width of the indicator
    final double centerX = cfg.size!.width / 2.0 + offset.dx;

    canvas.drawLine(
      Offset(centerX - indicatorWidth / 2, 0), // Center the indicator
      Offset(centerX + indicatorWidth / 2, 0), // Center the indicator
      paint,
    );
  }
}
