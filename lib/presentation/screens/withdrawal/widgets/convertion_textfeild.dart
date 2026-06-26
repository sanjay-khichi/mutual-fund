import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

import '../../../common/colors.dart';

class CustomTextFieldForUnitAmount extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;
  final String suffixText;
  bool isFocused;
  final VoidCallback? onTapped;
  final TapRegionCallback? onTappedOutSie;
  final Function(String)? onSubmitted;
  final Function(String)? onChanged;
  final bool isError;
  final int? min;
  final int? max;
  final List<TextInputFormatter>? inputFormatters;

  CustomTextFieldForUnitAmount(
      {super.key,
      required this.controller,
      required this.focusNode,
      required this.hintText,
      required this.suffixText,
      required this.isFocused,
      required this.isError,
      this.onTapped,
        this.max,
        this.min,
      this.onTappedOutSie,
      this.inputFormatters,
      this.onSubmitted,
      this.onChanged});

  @override
  CustomTextFieldForUnitAmountState createState() => CustomTextFieldForUnitAmountState();
}

class CustomTextFieldForUnitAmountState extends State<CustomTextFieldForUnitAmount> {
  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.all(5.sp),
      decoration: BoxDecoration(
        border: Border.all(
          width: 2,
          color: widget.isError
              ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
              : widget.isFocused
              ? setColor(light: lightPrimary, dark: darkPrimary)
              : setColor(light: lightTertiary, dark: darkTertiary),
        ),
        borderRadius: const BorderRadius.all(Radius.circular(12.0)),
        color: Colors.white,
      ),
      child: TextFormField(
        //autofocus: true,
        maxLength: widget.max,
        focusNode: widget.focusNode,
        controller: widget.controller,
        //enabled: widget.isFocused,
        onTapOutside: widget.onTappedOutSie,
        cursorColor: setColor(light: lightTextColor, dark: darkTextColor),
        onTap: widget.onTapped,
        style: textTheme().titleMedium!.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 24.sp,
            color: setColor(light: lightTextColor, dark: darkTextColor)),
        decoration: InputDecoration(
          isDense: false,
          suffixIcon: Padding(
            padding: EdgeInsets.only(top: 9.sp, right: 15.sp),
            child: Text(widget.suffixText,
                style: textTheme().titleMedium!.copyWith(
                  color: widget.isFocused
                      ? setColor(light: lightTextColor, dark: darkTextColor)
                      : setColor(light: lightInActiveColor, dark: darkInActiveColor),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                )),
          ),
          hintText: widget.hintText,
          hintStyle: textTheme().titleMedium!.copyWith(
              color: setColor(light: disabledCheck, dark: disabledCheck),
              fontSize: 24.sp,
              fontWeight: FontWeight.w500),
          contentPadding: EdgeInsets.only(left: 15.sp, right: 15.sp, top: 2.sp),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
        ),
        onChanged: widget.onChanged,
        inputFormatters: widget.inputFormatters ?? [],
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textInputAction: TextInputAction.done,
      ),
    );

    /*return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: (){
        if (widget.onTapped != null) {
          widget.onTapped!();
        }
        widget.focusNode.requestFocus();
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            width: 1,
            color: widget.isError
                ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                : widget.isFocused
                    ? setColor(light: lightPrimary, dark: darkPrimary)
                    : setColor(light: lightTertiary, dark: darkTertiary),
          ),
          borderRadius: const BorderRadius.all(Radius.circular(12.0)),
            color: Colors.white,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: mediaQuery.size.width * 0.05),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: mediaQuery.size.height * 0.01),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        enabled: widget.isFocused,
                        focusNode: widget.focusNode,
                        inputFormatters: widget.inputFormatters ?? [],
                        keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                        controller: widget.controller,
                        //onSubmitted: widget.onSubmitted,
                        onTapOutside: (event) => FocusScope.of(context).unfocus(),
                        onTap: widget.onTapped,
                        autofocus: widget.isFocused,
                        onChanged: widget.onChanged,
                        cursorColor: setColor(light: lightTextColor, dark: darkTextColor),
                        style: textTheme().titleMedium!.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 24.sp,
                            color: setColor(light: lightTextColor, dark: darkTextColor)),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: widget.hintText,
                          hintStyle: textTheme()
                              .titleLarge!
                              .copyWith(color: setColor(light: disabledCheck, dark: disabledCheck),fontSize: 24.sp),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Visibility(
                visible: true,
                maintainSize: false,
                child: Text(
                  widget.suffixText,
                  style:  textTheme().titleMedium!.copyWith(
                    color: widget.isFocused ? setColor(light: lightTextColor, dark: darkTextColor) : setColor(light: lightInActiveColor, dark: darkInActiveColor),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );*/
  }
}
