// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonRadioWidget extends StatefulWidget {
  final dynamic currentValue; // The current value of the radio button.
  final dynamic value; // The current value of the radio button.
  Function(dynamic)? onTap;
  final String? title; // Function to handle the tap event.

  CommonRadioWidget({super.key, required this.currentValue, this.onTap, required this.value, this.title});

  @override
  State<CommonRadioWidget> createState() => _CommonRadioWidgetState();
}

class _CommonRadioWidgetState extends State<CommonRadioWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onTap!(widget.value);
      },
      child: Row(
        children: [
          Container(
            height: 25,
            width: 25,
            decoration: BoxDecoration(
              border: Border.all(
                color: widget.currentValue == widget.value
                    ? setColor(light: lightPrimary, dark: darkPrimary)
                    : setColor(
                        light: lightInActiveColor,
                        dark: darkInActiveColor), // You can customize the border color here.
                width: 1,
              ),
              shape: BoxShape.circle,
            ),
            child: widget.currentValue == widget.value
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: setColor(
                              light: lightPrimary,
                              dark: darkPrimary), // You can customize the fill color here.
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  )
                : null, // If not selected, show nothing.
          ),
          const SizedBox(
            width: 10,
          ),
          Text(
            widget.title!,
            style: textTheme().titleLarge?.copyWith(
                  color: widget.currentValue == widget.value
                      ? setColor(light: lightPrimary, dark: darkPrimary)
                      : setColor(light: lightBodyColor, dark: darkBodyColor),
                  fontWeight: widget.currentValue == widget.value ? FontWeight.w800 : FontWeight.w500,
                  fontSize: 14.0.sp,
                  height: 0,
                ),
          ),
        ],
      ),
    );
  }
}
