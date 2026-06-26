// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/error_model.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/text.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

class CustomContainerTestField extends StatefulWidget {
  CustomContainerTestField(
      {super.key,
      this.isError,
      this.controller,
      this.isEnable,
      this.focus,
      this.isOpen,
      this.callback,
      this.prefix,
      this.maxLength,
      this.title});

  TextEditingController? controller;
  ErrorModel? isError;
  Function? callback;
  bool? isOpen;
  bool? isEnable;
  int? maxLength;
  FocusNode? focus;
  Widget? prefix;
  String? title;

  @override
  State<CustomContainerTestField> createState() => _CustomContainerTestFieldState();
}

class _CustomContainerTestFieldState extends State<CustomContainerTestField> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late FocusNode focusNode;

  @override
  void initState() {
    super.initState();
    focusNode = FocusNode();
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        focusNode.requestFocus();
      },
      child: Container(
        decoration: BoxDecoration(
          color: setColor(light: lightFillBackground, dark: darkFillBackground),
          border: Border.all(
              color: widget.isError!.isError!
                  ? setColor(light: lightWarningTextColor, dark: lightWarningTextColor)
                  : widget.isOpen == true
                      ? setColor(
                          light: lightPrimary,
                          dark: darkPrimary,
                        )
                      : setColor(light: lightBorderMuteColor, dark: lightBorderMuteColor),
              width: widget.isOpen == true ? 2 : 1),
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: 20.sp,
            top: 16.sp,
            bottom: 16.sp,
            right: 20.sp,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(widget.title!,
                  style: textTheme().bodyMedium?.copyWith(
                      height: 0,
                      color: setColor(light: lightBodyColor, dark: darkBodyColor),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400)),
               SizedBox(
                height: 8.sp,
              ),
              Form(
                key: _formKey,
                child: TextFormField(
                  controller: widget.controller,
                  maxLength: widget.maxLength ?? 6,
                  onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  enabled: widget.isEnable,
                  keyboardType: TextInputType.number,
                  focusNode: focusNode,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    FilteringTextInputFormatter.deny(RegExp(r'[,.]')), // Deny commas and periods
                  ],
                  style: textTheme().bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 16.sp,
                  ),
                  textAlign: TextAlign.start,
                  decoration: InputDecoration(
                    fillColor: setColor(light: lightFillBackground, dark: darkFillBackground),
                    counterText: '',
                    //contentPadding: EdgeInsets.only(bottom: 3),
                    border: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    prefixIcon: widget.prefix,
                    prefixIconConstraints: BoxConstraints(
                      maxWidth: 20.sp,
                      minWidth: 6.sp,
                    ),
                    //prefix: widget.prefix,
                  ),
                  onChanged: (value) {
                    widget.callback!();
                  },
                ),
              ),
              widget.isError?.isError == true
                  ? Column(
                children: [
                   SizedBox(
                    height: 2.sp,
                  ),
                  if (widget.isError?.isError == true) ...[
                    Text(widget.isError!.message.toString(),
                        style: textTheme().bodyMedium?.copyWith(
                            color: setColor(light: lightWarningTextColor, dark: lightWarningTextColor))),
                  ],
                   SizedBox(
                    height: 2.sp,
                  ),
                ],
              )
                  : SizedBox(),
            ],
          )


        ),
      ),
    );
  }
}

Widget amtChip(BuildContext context, String amt) {
  return Container(
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: setColor(light: lightFillBackground, dark: darkFillBackground),
        border: Border.all(color: actionBackgroundColor)),
    child: Padding(
      padding: EdgeInsets.only(
        left: 18.sp,
        right: 20.sp,
        top: 8,
        bottom: 8,
      ),
      child: MyText(
        title: amt,
        color: setColor(
          light: lightTextColor,
          dark: darkTextColor,
        ),
        fontWeight: FontWeight.w500,
        size: 16,
        // style: textTheme().titleMedium?.copyWith(
        //       fontWeight: FontWeight.w500,
        //       fontSize: 16,
        //     ),
      ),
      // child: Text(
      //   //
      //   amt,
      //   style: textTheme().titleMedium?.copyWith(
      //         fontWeight: FontWeight.w500,
      //         fontSize: 16,
      //       ),
      // ),
    ),
  );
}

class CustomContainerOTPField extends StatefulWidget {
  CustomContainerOTPField(
      {super.key,
      this.isError,
      this.controller,
      this.isEnable,
      this.focus,
      this.isOpen,
      this.callback,
      this.prefix,
      this.maxLength,
      this.title});

  TextEditingController? controller;
  ErrorModel? isError;
  Function? callback;
  bool? isOpen;
  bool? isEnable;
  int? maxLength;
  FocusNode? focus;
  Widget? prefix;
  String? title;

  @override
  State<CustomContainerOTPField> createState() => _CustomContainerOTPFieldState();
}

class _CustomContainerOTPFieldState extends State<CustomContainerOTPField> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: setColor(light: lightFillBackground, dark: darkFillBackground),
        border: Border.all(
            color: widget.isError!.isError!
                ? setColor(light: lightWarningTextColor, dark: lightWarningTextColor)
                : widget.isOpen == true
                    ? setColor(
                        light: lightPrimary,
                        dark: darkPrimary,
                      )
                    : setColor(light: lightBorderMuteColor, dark: lightBorderMuteColor),
            width: widget.isOpen == true ? 2 : 1),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 20, top: 12.0, right: 20.0, bottom: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 5,
            ),
            Text(widget.title!,
                style: textTheme().bodyMedium?.copyWith(
                    color: setColor(light: lightBodyColor, dark: darkBodyColor),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400)),
            const SizedBox(
              height: 6,
            ),
            Form(
              key: _formKey,
              child: TextFormField(
                controller: widget.controller,
                maxLength: widget.maxLength ?? 6,
                onTapOutside: (event) => FocusScope.of(context).unfocus(),
                enabled: widget.isEnable,
                keyboardType: TextInputType.number,
                focusNode: widget.focus,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  FilteringTextInputFormatter.deny(RegExp(r'[,.]')), // Deny commas and periods
                ],
                style: textTheme().bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                textAlign: TextAlign.start,
                decoration: InputDecoration(
                  fillColor: setColor(light: lightFillBackground, dark: darkFillBackground),
                  counterText: '',
                  contentPadding: EdgeInsets.only(bottom: 3),
                  border: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  prefixIcon: widget.prefix,
                  prefixIconConstraints: BoxConstraints(
                    maxWidth: 20.sp,
                    minWidth: 6.sp,
                  ),
                  //prefix: widget.prefix,
                ),
                onChanged: (value) {
                  widget.callback!();
                },
              ),
            ),
            widget.isError?.isError == true
                ? Column(
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      if (widget.isError?.isError == true) ...[
                        Text(widget.isError!.message.toString(),
                            style: textTheme().bodyMedium?.copyWith(
                                color: setColor(light: lightWarningTextColor, dark: lightWarningTextColor))),
                      ],
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  )
                : SizedBox(),
          ],
        ),
      ),
    );
  }
}
