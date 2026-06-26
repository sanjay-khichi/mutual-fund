import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/text.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

Widget frequencyChip(
  BuildContext context,
  String title,
  bool isSelected,
) {
  return Container(
    alignment: Alignment.center,
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: isSelected
            ? setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor)
            : setColor(light: lightFillBackground, dark: darkFillBackground),
        border: Border.all(
            color:
                isSelected ? setColor(light: lightTitleColor, dark: darkTitleColor) : actionBackgroundColor)),
    child: Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 21,
        // top: 0,
        // bottom: 6,
      ),
      child: MyText(
        title: title,
        color: isSelected
            ? setColor(light: lightTitleColor, dark: darkTitleColor)
            : setColor(light: lightTextColor, dark: darkTextColor),
        fontWeight: FontWeight.w500,
        textAlign: TextAlign.center,
        size: 16.sp,
      ),
    ),
  );
}
