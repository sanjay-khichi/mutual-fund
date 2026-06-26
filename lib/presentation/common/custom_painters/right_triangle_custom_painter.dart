import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class RightTriangleCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(0, 0);
    path_0.lineTo(0, size.height);
    path_0.lineTo(size.width, size.height);
    path_0.lineTo(0, 0);
    path_0.close();

    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.shader = ui.Gradient.linear(
        Offset(size.width * 6.250000, size.height * 0.2142857),
        Offset(size.width * 1.154650, size.height * 0.9310086),
        [const Color(0xffBABABA).withOpacity(1), const Color(0xffC2C2C2).withOpacity(0.21)],
        [0, 1]);
    canvas.drawPath(path_0, paint0Fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
