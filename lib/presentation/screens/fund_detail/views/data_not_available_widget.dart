import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DataNotAvailable extends StatelessWidget {
  final String? value;
  final EdgeInsetsGeometry? margin;

  const DataNotAvailable({super.key, this.value, this.margin});

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: margin ?? const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        decoration: BoxDecoration(
            color: setColor(light: lightFillBackground, dark: darkFillBackground),
            borderRadius: BorderRadius.circular(16.0)),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Text(
              value ?? dataNotAvailableForThisFund,
              style: textTheme().bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 14.0.sp,
                  color: setColor(light: lightTextColor, dark: darkTextColor)),
            ),
          ),
        ));
  }
}
