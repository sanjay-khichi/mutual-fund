import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

class CommonElevatedButton extends StatelessWidget {
  final String text;
  final double width;
  final double height;
  final Color backgroundColor;
  final Color textColor;
  final Color borderColor;
  final double borderRadius;
  final void Function()? onPressed;
  final bool showBorder;

  const CommonElevatedButton({
    super.key,
    required this.text,
    this.width = double.infinity,
    this.height = 50.0,
    this.backgroundColor = Colors.blue,
    this.textColor = Colors.white,
    this.borderRadius = 16,
    this.showBorder = true,
    this.borderColor = Colors.blue,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        key: const ValueKey('bottomSheetOkay'),
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: BorderSide(color: showBorder ? borderColor : Colors.transparent),
          ),
        ),
        child: Text(
          text,
          style: textTheme()
              .bodyMedium
              ?.copyWith(color: textColor, fontSize: 14.sp, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
