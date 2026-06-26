import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/text.dart';

//custom widget background container for signup and signIn
class CustomContainer extends StatelessWidget {
  final Color containerColor;
  final Color borderColor;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Widget child;

  const CustomContainer(
      {super.key,
      this.margin,this.padding,
      required this.containerColor,
      required this.child,
      required this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:padding??const EdgeInsets.all(3.0),
      margin: margin??EdgeInsets.all(0),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        borderRadius:  BorderRadius.only(
            topLeft: Radius.circular(20.0.sp),
            topRight: Radius.circular(20.0.sp),
            bottomLeft: Radius.circular(20.0.sp),
            bottomRight: Radius.circular(20.0.sp)),
        color: containerColor,
      ),
      child: child,
    );
  }
}


