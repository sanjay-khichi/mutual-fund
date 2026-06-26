import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/error_model.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/one_time_investment_page.dart';

class UpiTextField extends StatefulWidget {
  UpiTextField(
      {super.key,
      this.isError,
      this.maxLength,
      this.isEnable,
      this.controller,
      this.isOpen,
      this.callback,
      required this.title,
      required this.inputType,
      this.isShowSuffix,
      this.suffix});

  TextEditingController? controller;
  ErrorModel? isError;
  void Function(String)? callback;
  TextInputType inputType;
  String title;
  bool? isOpen;
  bool? isEnable;
  int? maxLength;
  bool? isShowSuffix = false;
  Widget? suffix;

  @override
  State<UpiTextField> createState() => _CustomContainerTestFieldState();
}

class _CustomContainerTestFieldState extends State<UpiTextField> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 20.sp, top: 16.sp, bottom: 16.sp),
      decoration: BoxDecoration(
          color: setColor(light: lightFillBackground, dark: darkFillBackground),
          border: Border.all(
              color: (widget.isError != null && widget.isError!.isError == true)
                  ? setColor(light: lightWarningTextColor, dark: lightWarningTextColor)
                  : widget.isOpen == true
                      ? setColor(light: lightPrimary, dark: darkPrimary)
                      : setColor(light: lightFillBackground, dark: darkFillBackground),
              width: 2),
          borderRadius: BorderRadius.circular(16.0.sp)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title,
              style: textTheme().bodyMedium?.copyWith(
                  color: setColor(light: lightBodyColor, dark: darkBodyColor),
                  fontWeight: FontWeight.w400,
                  height: 0,
                  fontSize: 14.sp)),
           SizedBox(height: 8.sp),
          Stack(
            alignment: Alignment.centerRight,
            children: [
              Form(
                key: _formKey,
                child: TextFormField(
                  controller: widget.controller,
                  maxLength: widget.maxLength ?? 20,
                  enabled: widget.isEnable ?? true,
                  keyboardType: widget.inputType,
                  autofocus: true,
                  onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  style: textTheme().bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                      hintText: 'eg. johndoe@oksbi',
                      hintStyle: textTheme().titleSmall?.copyWith(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: setColor(light: lightInActiveColor, dark: lightInActiveColor)),
                      fillColor: setColor(light: lightFillBackground, dark: darkFillBackground),
                      counterText: '',
                      contentPadding: EdgeInsets.zero,
                      border: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedBorder: InputBorder.none),
                  onChanged: (value) {
                    widget.callback!(value);
                  },
                ),
              ),
              if (widget.isShowSuffix ?? false) widget.suffix ?? const SizedBox(),
            ],
          ),
          if (widget.isError != null && widget.isError!.isError == true)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5.0),
              child: Text(widget.isError!.message.toString(),
                  style: textTheme()
                      .bodyMedium
                      ?.copyWith(color: setColor(light: lightWarningTextColor, dark: lightWarningTextColor))),
            ),
        ],
      ),
    );
  }
}
