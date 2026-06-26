import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

AppBar commonAppBar(
    {String? title,
    required BuildContext context,
    List<Widget>? actions,
    void Function()? onTap,
    TextStyle? textStyle}) {
  return AppBar(
    backgroundColor: setColor(light: lightScaffoldBackground, dark: darkScaffoldBackground),
    elevation: 0,
    centerTitle: true,
    surfaceTintColor: Colors.transparent,
    actions: actions,
    title: Text(
      title ?? "",
      style: textStyle ??
          textTheme().titleMedium?.copyWith(
              color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
              fontSize: 16.sp,
              fontWeight: FontWeight.w500),
    ),
    leading: Padding(
      padding: const EdgeInsets.only(left: 24.0),
      child: GestureDetector(
        onTap: onTap ??
            () {
              Navigator.pop(context);
            },
        child: Image.asset(
          Assets.packages_mf_flutter_icons_mutual_funds_back_button_png,
          color: setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
        ),
      ),
    ),
  );
}
