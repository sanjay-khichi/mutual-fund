import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomListTile extends StatelessWidget {
  final String firstKey;
  final String firstValue;
  final String secondKey;
  final String secondValue;
  final bool firstInfoButton;
  final bool secondInfoButton;
  final void Function()? secondButtonOnTap;
  final void Function()? firstButtonOnTap;

  const CustomListTile(
      {super.key,
      required this.firstKey,
      required this.firstValue,
      required this.secondKey,
      required this.secondValue,
      this.firstInfoButton = false,
      this.secondInfoButton = false,
      this.secondButtonOnTap,
      this.firstButtonOnTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(firstValue,
                style: textTheme().bodyMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 16.0.sp,
                    color: setColor(light: lightTextColor, dark: darkTextColor))),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Visibility(
                  visible: firstKey.isNotEmpty,
                  child: Flexible(
                    child: Text(firstKey,
                        maxLines: 5,
                        style: textTheme().bodyMedium?.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
                  ),
                ),
                if (firstInfoButton)
                  InkWell(
                    onTap: firstButtonOnTap,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 6, bottom: 2.5),
                      child: Icon(Icons.info_outline,
                          size: 16,
                          color: setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor)),
                    ),
                  )
              ],
            )
          ],
        )),
        const SizedBox(width: 20),
        Expanded(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(secondValue,
                style: textTheme().bodyMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 16.0.sp,
                    color: setColor(light: lightTextColor, dark: darkTextColor))),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(secondKey,
                      maxLines: 5,
                      style: textTheme().bodyMedium?.copyWith(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
                ),
                if (secondInfoButton)
                  InkWell(
                    key: ValueKey(secondKey),
                    onTap: secondButtonOnTap,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 6, bottom: 2.5),
                      child: Icon(
                        Icons.info_outline,
                        size: 16,
                        color: setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                      ),
                    ),
                  )
              ],
            )
          ],
        )),
      ],
    );
  }
}
