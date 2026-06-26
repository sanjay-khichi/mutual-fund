import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dot.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DotWithValue extends StatelessWidget {
  final String value;
  final double fontSize;

  const DotWithValue({super.key, required this.value, this.fontSize = 14});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Dot(dotSize: 16, dotColor: setColor(light: lightBodyColor, dark: darkBodyColor)),
        const SizedBox(width: 5),
        Expanded(
          child: Text(value,
              style: textTheme().bodyMedium?.copyWith(
                  fontSize: 14.0.sp, color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
        ),
      ],
    );
  }
}
