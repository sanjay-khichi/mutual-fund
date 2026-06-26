import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SingleListTile extends StatelessWidget {
  final String singleKey;
  final String singleValue;
  final FontWeight valueFontWeight;

  const SingleListTile(
      {super.key,
      required this.singleKey,
      required this.singleValue,
      this.valueFontWeight = FontWeight.w800});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(singleKey,
              maxLines: 10,
              style: textTheme().bodyMedium?.copyWith(
                  fontSize: 14.0.sp, color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(singleValue,
                maxLines: 10,
                textAlign: TextAlign.end,
                style: textTheme().titleLarge?.copyWith(
                    fontSize: 14.0.sp,
                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                    fontWeight: FontWeight.w800)),
          ),
        ),
      ],
    );
  }
}
