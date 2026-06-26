import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/error_model.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/add_upi_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/widgets/form_field_upi.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EnterUpiIdBottomSheet extends StatefulWidget {
  final AddUpiVm value;

  const EnterUpiIdBottomSheet({super.key, required this.value});

  @override
  State<EnterUpiIdBottomSheet> createState() => _EnterUpiIdBottomSheetState();
}

class _EnterUpiIdBottomSheetState extends State<EnterUpiIdBottomSheet> {
  ErrorModel? isError;
  final TextEditingController vpaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(builder: (BuildContext context, StateSetter myState) {
      return Stack(
        children: [
          Container(
              padding: EdgeInsets.only(left: 16.sp, right: 16.sp, top: 10.sp),
              decoration: BoxDecoration(
                  color: setColor(light: lightScaffoldBackground, dark: darkScaffoldBackground),
                  borderRadius:
                       BorderRadius.only(topRight: Radius.circular(16.sp), topLeft: Radius.circular(16.sp))),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.enter_upi_id,
                      style: textTheme().titleLarge?.copyWith(
                          color: setColor(light: lightTextColor, dark: darkTextColor),
                          fontWeight: FontWeight.w800,
                          height: 0,
                          fontSize: 21.sp),
                    ),
                    SizedBox(height: 4.sp),
                    RichText(
                      text: TextSpan(
                        text: AppLocalizations.of(context)!.please_enter_upi_id_belonging_to_your_primary_bank_account,
                        style: textTheme().titleMedium?.copyWith(
                            color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                            fontSize: 14.sp,
                            height: 0,
                            fontWeight: FontWeight.w500),
                        children: <TextSpan>[
                          TextSpan(
                              text: AppLocalizations.of(context)!.yes_bank,
                              style: textTheme().titleMedium?.copyWith(
                                  color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                  fontSize: 14.sp,
                                  height: 0,
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.sp),
                    UpiTextField(
                        key: const ValueKey('upi_text_field'),
                        title: AppLocalizations.of(context)!.enter_upi_id,
                        controller: vpaController,
                        isError: isError,
                        inputType: TextInputType.emailAddress,
                        isEnable: true,
                        callback: (value) {}),
                    InkWell(
                      key: const ValueKey('upiSubmitButton'),
                      onTap: () {

                        if (widget.value.isVpaValidatedLoader == false) {
                          print("===========checklist=======");
                          print(widget.value.isVpaValidatedLoader);
                          if (vpaController.text.isNotEmpty) {
                            final RegExp upiIdRegExp = RegExp(r'^[a-zA-Z0-9.\-_]{2,256}@[a-zA-Z]{2,64}$');
                            if (!(upiIdRegExp.hasMatch(vpaController.text))) {
                              debugPrint('regex error');
                              isError = ErrorModel(isError: true, message: "Please enter valid UPI");
                            } else {
                              debugPrint('validate vpa');
                              widget.value.validateVpa(vpaController.text).then((value) {
                                if (value.status ?? false) {
                                  Navigator.pop(context);
                                } else if (value.status == false) {
                                  Flushbar(message: value.message, duration: Duration(seconds: 3))
                                      .show(context);
                                }
                                setState(() {});
                              });
                            }
                          } else {
                            debugPrint('empty error');
                            isError = ErrorModel(isError: true, message: "Please enter UPI id");
                          }
                        }
                        myState(() {});
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 15, top: 25),
                        child: Container(
                          height: 48.sp,
                          decoration: BoxDecoration(
                              color: setColor(light: lightTitleColor, dark: darkTitleColor),
                              borderRadius: BorderRadius.circular(16.sp)),
                          width: MediaQuery.sizeOf(context).width,
                          child: Center(
                              child: widget.value.isVpaValidatedLoader
                                  ? Center(
                                      child: CupertinoActivityIndicator(
                                          color:
                                              setColor(light: lightFillBackground, dark: darkFillBackground)))
                                  : Text(
                                      AppLocalizations.of(context)!.verify_and_transfer,
                                      style: textTheme().titleMedium?.copyWith(
                                          color: setColor(light: lightFillBackground, dark: darkFillBackground),
                                          fontWeight: FontWeight.w500,
                                          height: 0,
                                          fontSize: 14.sp),
                                    )),
                        ),
                      ),
                    )
                  ])),
          if (widget.value.isVpaValidatedLoader) Container(color: setColor(light: black12light, dark: black12light))
        ],
      );
    });
  }

// ErrorModel isValidation() {
//   if (isError == false) {
//     return ErrorModel(isError: false, message: "");
//   } else if (!isNotEmptyCondition(textEditingController.text)) {
//     return ErrorModel(isError: true, message: "Please enter valid UPI");
//   } else {
//     return ErrorModel(isError: false, message: "");
//   }
// }
}
