import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';

class MyText extends StatelessWidget {
  final String title;
  final Color color;
  final double? size;
  final TextAlign? textAlign;
  final FontWeight? fontWeight;
  final int? maxLine;

  const MyText(
      {super.key,
      required this.title,
      required this.color,
      this.size,
      this.textAlign,
      this.fontWeight,
      this.maxLine});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textAlign: textAlign,
      maxLines: maxLine,
      style: TextStyle(color: color, fontSize: size ?? 16.sp, fontWeight: fontWeight),
      //overflow: TextOverflow.ellipsis,
    );
  }
}
