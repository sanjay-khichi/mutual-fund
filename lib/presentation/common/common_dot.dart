import 'package:flutter/material.dart';

class Dot extends StatelessWidget {
  final Color dotColor;
  final double dotSize;

  const Dot({super.key, this.dotColor = const Color(0xffD1D0D7), this.dotSize = 14});

  @override
  Widget build(BuildContext context) {
    return Text('•', style: TextStyle(color: dotColor, fontSize: dotSize));
  }
}
