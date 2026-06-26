import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/error_model.dart';
import 'package:mf_flutter/presentation/common/text.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:intl/intl.dart'; // Add this import for number formatting

class CustomContainerTestField extends StatefulWidget {
  CustomContainerTestField(
      {super.key,
      this.isError,
      this.controller,
      this.isEnable,
      this.isOpen,
      this.prefixBoxConstraints,
      this.callback,
      this.prefix,
      this.focus,
      this.isWeek,
      this.maxLength,
      this.title,
      required this.oneTime
      });

  TextEditingController? controller;
  ErrorModel? isError;
  Function? callback;
  bool? isOpen;
  bool? isWeek;
  bool? isEnable;
  int? maxLength;
  FocusNode? focus;
  Widget? prefix;
  String? title;
  BoxConstraints? prefixBoxConstraints;
  bool oneTime;

  @override
  State<CustomContainerTestField> createState() => _CustomContainerTestFieldState();
}

class _CustomContainerTestFieldState extends State<CustomContainerTestField> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final NumberFormat _formatter = NumberFormat('#,###');

  void _formatInput() {
    if (widget.controller == null) return;

    String text = widget.controller!.text.replaceAll(',', '');
    if (text.isEmpty) return;

    int value = int.tryParse(text) ?? 0;

    if (value > 100000) {
      value = 100000;
    }

    widget.controller!.value = TextEditingValue(
      text: _formatter.format(value),
      selection: TextSelection.collapsed(offset: _formatter.format(value).length),
    );
  }

  @override
  void initState() {
    super.initState();
    if(widget.oneTime){
      widget.controller?.addListener(_formatInput);
    }

  }

  @override
  void dispose() {
    if(widget.oneTime){
      widget.controller?.removeListener(_formatInput);
    }
    super.dispose();
  }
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
            width: widget.isOpen == true ? 2.sp : 1.sp),
        borderRadius: BorderRadius.circular(16.0.sp),
      ),
      child: Padding(
        padding: EdgeInsets.only(
            left: 20.sp, top: 12.0.sp, right: 20.0.sp, bottom: widget.isError?.isError == true ? 16.sp : 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             SizedBox(
              height: 5.sp,
            ),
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
                autofocus: true,
                controller: widget.controller,
                maxLength: widget.maxLength ?? 6,
                focusNode: widget.focus,
                onTapOutside: (event) => FocusScope.of(context).unfocus(),
                enabled: widget.isEnable,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  FilteringTextInputFormatter.deny(RegExp(r'[,.]')), // Deny commas and periods
                ],
                style: textTheme()
                    .bodyLarge
                    ?.copyWith(fontWeight: FontWeight.w500, fontSize: widget.isWeek ?? false ? 14.sp : 16.sp),
                textAlign: TextAlign.start,
                decoration: InputDecoration(
                  fillColor: setColor(light: lightFillBackground, dark: darkFillBackground),
                  counterText: '',
                  contentPadding: EdgeInsets.only(bottom: 2),
                  border: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  prefixIcon: widget.prefix,
                  prefixIconConstraints: widget.prefixBoxConstraints,
                ),
                onChanged: (value) {
                  widget.callback!();
                },
              ),
            ),
            if (widget.isError?.isError == true) ...[
              const SizedBox(
                height: 6,
              ),
              Text(
                widget.isError!.message.toString(),
                style: textTheme().bodyMedium?.copyWith(
                      color: setColor(light: lightWarningTextColor, dark: lightWarningTextColor),
                    ),
              ),
            ],
            SizedBox(
              height: widget.isError?.isError == true ? 0 : 16,
            ),
          ],
        ),
      ),
    );
  }
}

Widget amtChip(BuildContext context, String amt) {
  return Container(
    alignment: Alignment.center,
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.sp),
        color: setColor(light: lightFillBackground, dark: darkFillBackground),
        border: Border.all(color: actionBackgroundColor)),
    child: Padding(
      padding:  EdgeInsets.only(left: 18.sp, right: 18.sp, top: 7.sp, bottom: 7.sp),
      child : Text(
          amt,
         style: textTheme().bodyMedium?.copyWith(
           fontSize: 16.sp,
           fontWeight: FontWeight.w500,
           height: 0
        ),
      )

    ),
  );
}
