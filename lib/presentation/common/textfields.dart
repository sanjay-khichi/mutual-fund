// ignore_for_file: must_be_immutable

import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/investment_calculator_vm.dart';
import 'package:provider/provider.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'common_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MutualFundsTextField extends StatefulWidget {
  MutualFundsTextField(
      {super.key,
      this.sliderValue,
      this.onChange,
      this.keyboardType,
      this.isShowPrefix,
      this.isDecimal,
      this.prefix,
      this.isShowSuffix,
      this.suffix,
      this.width,
      this.onSlide,
      this.color,
      this.max,
      this.controller,
      this.text,
      this.min,
      required this.sliderKey});

  String? text;
  Color? color;
  double? width;
  TextEditingController? controller;
  TextInputType? keyboardType = TextInputType.text;
  bool? isShowSuffix = false;
  Widget? suffix;
  bool? isShowPrefix = false;
  Widget? prefix;
  Function(dynamic val)? onChange;
  int? max;
  int? min;
  bool? isDecimal = false;
  double? sliderValue;
  Function(dynamic val)? onSlide;
  ValueKey sliderKey;

  @override
  State<MutualFundsTextField> createState() => _MutualFundsTextFieldState();
}

class _MutualFundsTextFieldState extends State<MutualFundsTextField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                //mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.text ?? "",
                    style: textTheme().titleLarge?.copyWith(
                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                          fontSize: 14.0.sp,
                          fontWeight: FontWeight.w500,
                          height: 0,
                        ),
                  ),
                  if (isNotEmptyCondition(widget.controller!.text)) ...[
                    if (double.parse(widget.controller!.text.replaceAll(",", "")) < widget.min!) ...[
                      Text(
                        "Minimum value allowed is ${widget.min}",
                        style: textTheme().bodyMedium?.copyWith(
                              color: setColor(light: lightWarningTextColor, dark: darkWarningTextColor),
                              fontSize: 12.0.sp,
                              fontWeight: FontWeight.w400,
                              height: 0,
                            ),
                      ),
                    ] else
                      ...[]
                  ] else ...[
                    Text(
                      "Minimum value allowed is ${widget.min}",
                      style: textTheme().bodyMedium?.copyWith(
                            color: setColor(
                              light: lightWarningTextColor,
                              dark: darkWarningTextColor,
                            ),
                            fontSize: 12.0.sp,
                            fontWeight: FontWeight.w400,
                            height: 0,
                          ),
                    ),
                  ]
                ],
              ),
              IntrinsicWidth(
                  child: TextFormField(
                cursorColor: setColor(light: lightPrimary, dark: darkPrimary),
                keyboardType: widget.keyboardType,
                controller: widget.controller,
                style: textTheme().headlineSmall?.copyWith(
                      fontSize: 14.0.sp,
                      fontWeight: FontWeight.w500,
                    ),
                decoration: InputDecoration(
                    hintText: "0",
                    errorMaxLines: 1,
                    suffix: widget.isShowSuffix == true ? widget.suffix : null,
                    prefix: widget.isShowPrefix == true ? widget.prefix : null,
                    errorStyle: const TextStyle(height: 0.0),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black, // Border color (#E1ECFC)
                        width: 1.0, // Border width
                      ),

                      borderRadius: BorderRadius.circular(8.0), // Border radius
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: setColor(
                            light: lightBorderMuteColor, dark: darkBorderMuteColor), // Border color (#E1ECFC)
                        width: 1.0, // Border width
                      ),
                      borderRadius: BorderRadius.circular(8.0), // Border radius
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                        width: 1.0, // Border width
                      ),
                      borderRadius: BorderRadius.circular(8.0), // Border radius
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: setColor(light: lightWarningTextColor, dark: darkWarningTextColor),
                        width: 1.0, // Border width
                      ),
                      borderRadius: BorderRadius.circular(8.0), // Border radius
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: setColor(light: lightWarningTextColor, dark: darkWarningTextColor),
                        width: 1.0, // Border width
                      ),
                      borderRadius: BorderRadius.circular(8.0), // Border radius
                    ),
                    contentPadding: EdgeInsets.only(left: 12, right: 12, bottom: 8, top: 8)),
                onChanged: (val) {
                  setState(() {
                    widget.onChange!(val);
                  });
                },
                inputFormatters: <TextInputFormatter>[
                  if (widget.isDecimal == true) ...[
                    FilteringTextInputFormatter.allow(RegExp(r"[0-9.]")),
                    TextInputFormatter.withFunction((oldValue, newValue) {
                      try {
                        var newValueText = newValue.text;
                        if (newValueText == ".") {
                          newValueText = "1.";
                        }

                        final hasDecimal = newValueText.contains('.');

                        // If there is more than one ".", reject the input
                        if (newValueText.split('.').length > 2) {
                          return oldValue;
                        }

                        if (hasDecimal && newValueText.length - newValueText.indexOf('.') > 3) {
                          // Restrict to 2 decimal places
                          return oldValue;
                        }

                        final intValue = double.tryParse(newValueText);
                        final oldValues = double.tryParse(oldValue.text);

                        if (intValue != null) {
                          if (intValue > widget.max!) {
                            final newText = widget.max.toString();
                            final newTextSelection = TextSelection.collapsed(offset: newText.length);
                            return TextEditingValue(
                              text: newText,
                              selection: newTextSelection,
                            );
                          }
                        }

                        return TextEditingValue(text: newValueText, selection: newValue.selection);
                      } catch (e) {
                        return oldValue;
                      }
                    }),
                  ] else ...[
                    FilteringTextInputFormatter.digitsOnly,
                    TextInputFormatter.withFunction(
                      (oldValue, newValue) {
                        try {
                          dynamic intValue;
                          intValue = newValue.text.isNotEmpty ? double.parse(newValue.text) : 0;
                          if (intValue > widget.max!) {
                            final newText = widget.max.toString();
                            final newTextSelection = TextSelection.collapsed(offset: newText.length);
                            return TextEditingValue(
                              text: newText,
                              selection: newTextSelection,
                            );
                          } else {
                            return newValue;
                          }
                        } catch (e) {
                          return oldValue;
                        }
                      },
                    ),
                  ],
                ],
                textAlign: TextAlign.end,
                validator: (val) {
                  if (isNotEmptyCondition(val)) {
                    if (double.tryParse(val!.replaceAll(",", ""))! < widget.min!) {
                      return "";
                    } else {
                      return null;
                    }
                  } else {
                    return "";
                  }
                },
                //autovalidateMode: AutovalidateMode.onUserInteraction,
              )),
            ],
          ),
        ),
        Consumer<InvestmentCalculatorVM>(
          builder: (context, value, child) {
            return commonSlider(
                value: widget.sliderValue!,
                max: double.tryParse(widget.max.toString()),
                min: double.tryParse(widget.min.toString()),
                onSlide: widget.onSlide,
                sliderKey: widget.sliderKey);
          },
        ),
      ],
    );
  }
}
