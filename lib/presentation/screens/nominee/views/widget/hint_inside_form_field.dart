import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/error_model.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/one_time_investment_page.dart';

class HintInsideTextField extends StatefulWidget {
  HintInsideTextField(
      {super.key,
      this.isError,
      this.allowDigitsOnly,
      this.hint,
      this.maxLength,
      this.isEnable,
      this.isCapsOn,
      this.controller,
      this.isOpen,
      this.callback,
      this.focusNode,
      required this.title,
      required this.inputType,
      required this.showValidation,
      this.isShowSuffix,
      this.suffix,
      this.inputFormatters});
  TextEditingController? controller;
  ErrorModel? isError;
  void Function(String)? callback;
  TextInputType inputType;
  String title;
  String? hint;
  bool? isOpen;
  bool? isEnable;
  bool? isCapsOn;
  FocusNode? focusNode;
  bool? allowDigitsOnly;
  int? maxLength;
  bool? showValidation;
  bool? isShowSuffix = false;
  Widget? suffix;
  final List<TextInputFormatter>? inputFormatters;

  @override
  State<HintInsideTextField> createState() => _CustomContainerTestFieldState();
}

class _CustomContainerTestFieldState extends State<HintInsideTextField> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    print("=======isValidation(textEditingController)====");
    print(widget.controller?.text);
    return GestureDetector(
      onTap: () {
        widget.focusNode?.requestFocus();
      },
      child: Container(
        decoration: BoxDecoration(
          color: setColor(light: lightFillBackground, dark: darkFillBackground),
          border: Border.all(
              color: widget.showValidation!
                  ? setColor(
                      light: lightWarningTextColor, dark: lightWarningTextColor)
                  : widget.isOpen == true
                      ? setColor(
                          light: lightPrimary,
                          dark: darkPrimary,
                        )
                      : setColor(light: lightTertiary, dark: darkTertiary),
              width: 2),
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 15, top: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ' ${widget.title}',
                style: textTheme().bodyMedium?.copyWith(
                      color: setColor(light: lightBodyColor, dark: darkBodyColor),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
              ),
              const SizedBox(
                height: 5,
              ),
              Stack(
                alignment: Alignment.centerRight,
                children: [
                  Form(
                    key: _formKey,
                    child: TextFormField(
                      controller: widget.controller,
                      maxLength: widget.maxLength ?? 20,
                      enabled: widget.isEnable ?? true,
                      onTapOutside: (event) => FocusScope.of(context).unfocus(),
                      keyboardType: widget.inputType,
                      focusNode: widget.focusNode,
                      textCapitalization: (widget.isCapsOn ?? false)
                          ? TextCapitalization.characters
                          : TextCapitalization.none,
                      style: textTheme().bodyLarge?.copyWith(
                          fontSize: 16.sp, fontWeight: FontWeight.w500),
                      inputFormatters: widget.inputFormatters,
                      decoration: InputDecoration(
                        fillColor: setColor(
                            light: lightFillBackground, dark: darkFillBackground),
                        counterText: '',
                        hintText: widget.hint ?? '',
                        hintStyle: textTheme().titleSmall?.copyWith(
                              color: setColor(
                                  light: lightInActiveColor,
                                  dark: darkInActiveColor),
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                            ),
                        contentPadding: EdgeInsets.only(left: 4),
                        border: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        //suffix: widget.isShowSuffix == true ? widget.suffix : null,
                      ),
                      onChanged: (value) {
                        if (widget.callback != null) widget.callback!(value);
                      },
                    ),
                  ),
                  if (widget.isShowSuffix ?? false)
                    widget.suffix ?? const SizedBox(),
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              if (widget.showValidation == true) ...[
                Text(
                  widget.isError!.message.toString(),
                  style: textTheme().bodyMedium?.copyWith(
                        color: setColor(
                            light: lightWarningTextColor,
                            dark: darkWarningTextColor),
                      ),
                ),
              ],
              const SizedBox(
                height: 12,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField(
      {super.key,
      required this.heading,
      required this.hint,
      required this.controller,
      this.validator,
      this.constraints,
      this.maxLength,
      this.maxLines,
      this.errorMessage,
      this.keyboardType,
      this.enable = true,
      this.readOnly,
      this.suffixWidget,
      this.inputFormatters,
      this.contentPadding,
      this.containerPadding});

  final String heading;
  final String hint;
  final String? errorMessage;
  final BoxConstraints? constraints;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final bool? enable;
  final bool? readOnly;
  final int? maxLength;
  final int? maxLines;
  final Widget? suffixWidget;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final EdgeInsetsGeometry? contentPadding;
  final EdgeInsetsGeometry? containerPadding;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldtate();
}

class _CustomTextFormFieldtate extends State<CustomTextFormField> {
  bool _hasError = false;
  @override
  Widget build(BuildContext context) {
    final FocusNode focusNode = FocusNode();
    return GestureDetector(
        onTap: () {
          focusNode.requestFocus();
        },
        child: Container(
          padding: widget.containerPadding ??
              EdgeInsets.only(
                  left: 20, right: 20, top: 20, bottom: _hasError ? 8 : 4),
          decoration: BoxDecoration(
              border: Border.all(
                color: _hasError
                    ? setColor(
                        light: lightWarningTextColor,
                        dark: lightWarningTextColor)
                    : setColor(light: lightTertiary, dark: darkTertiary),
              ),
              borderRadius: BorderRadius.circular(16.r)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.heading,
                style: textTheme().bodyMedium?.copyWith(
                      color:
                          setColor(light: lightBodyColor, dark: darkBodyColor),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
              ),
              // SizedBox(height: 6.h),
              TextFormField(
                  readOnly: widget.readOnly ?? false,
                  focusNode: focusNode,
                  maxLength: widget.maxLength,
                  maxLines: widget.maxLines,
                  enabled: widget.enable,
                  // cursorColor: AppColors.primaryColor,
                  keyboardType: widget.keyboardType ?? TextInputType.text,
                  inputFormatters: widget.inputFormatters,
                  style: textTheme()
                      .bodyLarge
                      ?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                  validator: (value) {
                    final String? error;
                    widget.validator != null
                        ? error = widget.validator?.call(value)
                        : value!.trim().isEmpty
                            ? error = widget.errorMessage
                            : error = null;
                    setState(() {
                      _hasError = error != null;
                    });
                    return error;
                  },
                  controller: widget.controller,
                  decoration: InputDecoration(
                      contentPadding: widget.contentPadding,
                      constraints: widget.constraints,
                      counter: SizedBox(),
                      hintText: widget.hint,
                      border: InputBorder.none,
                      errorStyle: TextStyle(fontSize: 12),
                      errorBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      hintStyle: textTheme().titleSmall?.copyWith(
                            color: setColor(
                                light: lightInActiveColor,
                                dark: darkInActiveColor),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                      suffixIcon: widget.suffixWidget,
                      isDense: true,
                      suffixIconConstraints:
                          const BoxConstraints(minWidth: 2, minHeight: 2)))
            ],
          ),
        ));
  }
}
