import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

Widget keyValueWidget(
    {required String firstKey,
    required String firstValue,
    required String secondKey,
    required String secondValue,
    Color? firstKeyColor,
    Color? firstValueColor,
    Color? secondKeyColor,
    Color? secondValueColor}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            firstKey,
            style: textTheme().bodyMedium?.copyWith(
               height: 0,
                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                fontWeight: FontWeight.w500),
          ),
           SizedBox(
            height: 4.sp,
          ),
          Text(
            firstValue,
            style: textTheme().bodyMedium?.copyWith(
                height: 0,
                fontWeight: FontWeight.w800, fontSize: 14.sp
            ),
          ),
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            secondKey,
            style: textTheme().bodyMedium?.copyWith(
  fontSize: 14.sp,
  height: 0,
  color: setColor(
  light: lightBodyTextColor,
  dark: darkBodyTextColor),
  fontWeight: FontWeight.w500,
               ),
          ),
           SizedBox(
            height: 4.sp,
          ),
          Text(
            secondValue,
            style: textTheme().bodyMedium?.copyWith(height: 0,
                fontWeight: FontWeight.w800, fontSize: 14.sp),
          ),
        ],
      ),
    ],
  );
}
