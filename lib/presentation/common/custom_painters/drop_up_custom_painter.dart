import 'package:flutter/material.dart';

class CustomDropDownIconCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.5000150, size.height * 0.9166650);
    path_0.cubicTo(size.width * 0.2698965, size.height * 0.9166650, size.width * 0.08334950,
        size.height * 0.7301000, size.width * 0.08334950, size.height * 0.4999960);
    path_0.cubicTo(size.width * 0.08334950, size.height * 0.2698900, size.width * 0.2698965,
        size.height * 0.08332900, size.width * 0.5000150, size.height * 0.08332900);
    path_0.cubicTo(size.width * 0.7301100, size.height * 0.08332900, size.width * 0.9166850,
        size.height * 0.2699035, size.width * 0.9166850, size.height * 0.4999960);
    path_0.cubicTo(size.width * 0.9166850, size.height * 0.7300900, size.width * 0.7301100,
        size.height * 0.9166650, size.width * 0.5000150, size.height * 0.9166650);
    path_0.close();
    path_0.moveTo(size.width * 0.5000150, size.height * 0.8541650);
    path_0.cubicTo(size.width * 0.6955900, size.height * 0.8541650, size.width * 0.8541850,
        size.height * 0.6955700, size.width * 0.8541850, size.height * 0.4999960);
    path_0.cubicTo(size.width * 0.8541850, size.height * 0.3044215, size.width * 0.6955900,
        size.height * 0.1458290, size.width * 0.5000150, size.height * 0.1458290);
    path_0.cubicTo(size.width * 0.3044150, size.height * 0.1458290, size.width * 0.1458495,
        size.height * 0.3044065, size.width * 0.1458495, size.height * 0.4999960);
    path_0.cubicTo(size.width * 0.1458495, size.height * 0.6955850, size.width * 0.3044150,
        size.height * 0.8541650, size.width * 0.5000150, size.height * 0.8541650);
    path_0.close();
    path_0.moveTo(size.width * 0.3740290, size.height * 0.5851750);
    path_0.cubicTo(size.width * 0.3618150, size.height * 0.5942750, size.width * 0.3444515,
        size.height * 0.5933050, size.width * 0.3333335, size.height * 0.5822350);
    path_0.cubicTo(size.width * 0.3211030, size.height * 0.5700550, size.width * 0.3210605,
        size.height * 0.5502700, size.width * 0.3332380, size.height * 0.5380400);
    path_0.lineTo(size.width * 0.4778630, size.height * 0.3927905);
    path_0.lineTo(size.width * 0.4813725, size.height * 0.3897490);
    path_0.cubicTo(size.width * 0.4936255, size.height * 0.3806245, size.width * 0.5110500,
        size.height * 0.3816385, size.width * 0.5221500, size.height * 0.3927905);
    path_0.lineTo(size.width * 0.6667750, size.height * 0.5380400);
    path_0.lineTo(size.width * 0.6697950, size.height * 0.5415500);
    path_0.cubicTo(size.width * 0.6788450, size.height * 0.5538050, size.width * 0.6778000,
        size.height * 0.5711650, size.width * 0.6666800, size.height * 0.5822350);
    path_0.lineTo(size.width * 0.6631700, size.height * 0.5852550);
    path_0.cubicTo(size.width * 0.6509150, size.height * 0.5943050, size.width * 0.6335600,
        size.height * 0.5932600, size.width * 0.6224900, size.height * 0.5821400);
    path_0.lineTo(size.width * 0.4999660, size.height * 0.4591610);
    path_0.lineTo(size.width * 0.3775275, size.height * 0.5821400);
    path_0.lineTo(size.width * 0.3740290, size.height * 0.5851750);
    path_0.close();

    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.color = const Color(0xff191737).withOpacity(1.0);
    canvas.drawPath(path_0, paint0Fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
