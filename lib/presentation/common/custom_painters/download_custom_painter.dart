import 'package:flutter/material.dart';

class DownloadCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.5000206, size.height * 0.1862647);
    path_0.cubicTo(size.width * 0.3162706, size.height * 0.1862647, size.width * 0.1666869,
        size.height * 0.3270494, size.width * 0.1666869, size.height * 0.4999906);
    path_0.cubicTo(size.width * 0.1666869, size.height * 0.6729294, size.width * 0.3162706,
        size.height * 0.8137176, size.width * 0.5000206, size.height * 0.8137176);
    path_0.cubicTo(size.width * 0.6837688, size.height * 0.8137176, size.width * 0.8333563,
        size.height * 0.6729294, size.width * 0.8333563, size.height * 0.4999906);
    path_0.cubicTo(size.width * 0.8333563, size.height * 0.3270494, size.width * 0.6837688,
        size.height * 0.1862647, size.width * 0.5000206, size.height * 0.1862647);
    path_0.close();
    path_0.moveTo(size.width * 0.5000206, size.height * 0.6568529);
    path_0.lineTo(size.width * 0.3333538, size.height * 0.4999906);
    path_0.lineTo(size.width * 0.4583538, size.height * 0.4999906);
    path_0.lineTo(size.width * 0.4583538, size.height * 0.3431276);
    path_0.lineTo(size.width * 0.5416869, size.height * 0.3431276);
    path_0.lineTo(size.width * 0.5416869, size.height * 0.4999906);
    path_0.lineTo(size.width * 0.6666875, size.height * 0.4999906);
    path_0.lineTo(size.width * 0.5000206, size.height * 0.6568529);
    path_0.close();

    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.color = const Color(0xffEA3636).withOpacity(1.0);
    canvas.drawPath(path_0, paint0Fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.4999794, size.height * 0.1862841);
    path_1.cubicTo(size.width * 0.6837313, size.height * 0.1862841, size.width * 0.8333125,
        size.height * 0.3270682, size.width * 0.8333125, size.height * 0.5000094);
    path_1.cubicTo(size.width * 0.8333125, size.height * 0.6729529, size.width * 0.6837313,
        size.height * 0.8137353, size.width * 0.4999794, size.height * 0.8137353);
    path_1.cubicTo(size.width * 0.3162294, size.height * 0.8137353, size.width * 0.1666462,
        size.height * 0.6729529, size.width * 0.1666462, size.height * 0.5000094);
    path_1.cubicTo(size.width * 0.1666462, size.height * 0.3270682, size.width * 0.3162294,
        size.height * 0.1862841, size.width * 0.4999794, size.height * 0.1862841);
    path_1.close();
    path_1.moveTo(size.width * 0.4999794, size.height * 0.1078529);
    path_1.cubicTo(size.width * 0.2699794, size.height * 0.1078529, size.width * 0.08331313,
        size.height * 0.2835388, size.width * 0.08331313, size.height * 0.5000094);
    path_1.cubicTo(size.width * 0.08331313, size.height * 0.7164824, size.width * 0.2699794,
        size.height * 0.8921647, size.width * 0.4999794, size.height * 0.8921647);
    path_1.cubicTo(size.width * 0.7299813, size.height * 0.8921647, size.width * 0.9166437,
        size.height * 0.7164824, size.width * 0.9166437, size.height * 0.5000094);
    path_1.cubicTo(size.width * 0.9166437, size.height * 0.2835388, size.width * 0.7299813,
        size.height * 0.1078529, size.width * 0.4999794, size.height * 0.1078529);
    path_1.close();

    Paint paint1Fill = Paint()..style = PaintingStyle.fill;
    paint1Fill.color = const Color(0xffEA3636).withOpacity(1.0);
    canvas.drawPath(path_1, paint1Fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
