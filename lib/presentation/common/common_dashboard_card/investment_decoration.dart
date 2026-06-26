import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Define the colors and stops for the gradient
    List<Color> gradientColors = [
      const Color.fromRGBO(194, 194, 194, 0.21),
      const Color(0xFFBABABA),
    ];
    List<double> stops = [0.1226, 1.066];

    // Create a linear gradient
    final gradient = ui.Gradient.linear(
      Offset(0, size.height),
      Offset(size.width, 0),
      gradientColors,
      stops,
    );

    Paint paint = Paint()
      ..shader = gradient // Use the gradient as the fill
      ..style = PaintingStyle.fill;
    Path path = Path();
    path.moveTo(-2.0, size.height);
    path.lineTo(size.width, 0.0);
    path.lineTo(size.width, size.height);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

class UpsideDownTrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    List<Color> gradientColors = [
      const Color.fromRGBO(194, 194, 194, 0.21),
      const Color(0xFFBABABA),
    ];
    List<double> stops = [0.1226, 1.066];

    // Create a linear gradient
    final gradient = ui.Gradient.linear(
      Offset(0, size.height),
      Offset(size.width, 0),
      gradientColors,
      stops,
    );

    Paint paint = Paint()
      ..shader = gradient // Use the gradient as the fill
      ..style = PaintingStyle.fill;
    Path path = Path();

    // Move to the top-right corner
    path.moveTo(size.width - 10, 0.0);

    // Draw a line to the bottom-left corner
    path.lineTo(0.0, size.height);

    // Draw a line to the bottom-right corner
    path.lineTo(size.width + 2, size.height);

    // Close the path to complete the upside-down triangle
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

/*
class DottedLinearPercentIndicator extends StatelessWidget {
  final double width;
  final double lineHeight;
  final double percent;
  final Radius barRadius;
  final Color backgroundColor;
  final Color progressColor;
  final int numberOfDots;

  const DottedLinearPercentIndicator({
    super.key,
    required this.width,
    required this.lineHeight,
    required this.percent,
    required this.barRadius,
    required this.backgroundColor,
    required this.progressColor,
    required this.numberOfDots,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Stack(
        alignment: Alignment.center,
        children: [
          LinearPercentIndicator(
            lineHeight: lineHeight,
            percent: percent,
            progressColor: progressColor,
            backgroundColor: backgroundColor,
            padding: EdgeInsets.zero,
            animation: true,
            animateFromLastPercent: true,
            barRadius: barRadius,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                10,
                    (index) {
                  return Container(
                    width: 6.0, // Adjust the dot size as needed
                    height: 6.0,
                    decoration: BoxDecoration(
                      color: index < percent * 10
                          ? setColor(light: lightFillBackground, dark: darkFillBackground)
                          : null,
                      shape: BoxShape.circle,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}*/
