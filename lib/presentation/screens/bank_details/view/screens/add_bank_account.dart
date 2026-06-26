import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view_model/add_bank_account_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/hint_inside_form_field.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';

class AddBankAccount extends StatefulWidget {
  final bool payViaUPI;
  const AddBankAccount({super.key, required this.payViaUPI});

  @override
  State<AddBankAccount> createState() => _AddBankAccountState();
}

class _AddBankAccountState extends State<AddBankAccount> {
  late AddBankAccountVM addBankAccountVM;

  FocusNode nameNode = FocusNode();
  FocusNode accountNumberNode = FocusNode();
  FocusNode ifscNode = FocusNode();


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    addBankAccountVM = Provider.of<AddBankAccountVM>(context, listen: false);
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    addBankAccountVM.nameController.clear();
    addBankAccountVM.accountNumberController.clear();
    addBankAccountVM.ifscController.clear();
    addBankAccountVM.isOpenIfsc =false;
    addBankAccountVM.isErrorIfsc =false;
    addBankAccountVM.isOpenName =false;
    addBankAccountVM.isErrorName =false;
    addBankAccountVM.isOpenAccountNumber =false;
    addBankAccountVM.isErrorAccountNumber =false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: addBank(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.sp,vertical: addBankAccountVM.isOpenIfsc?0:20.sp),
        child: CommonElevatedButton(
            key: const ValueKey('add_update_button'),
            showBorder: false,
            text: AppLocalizations.of(context)!.fetch_details,
            textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
            onPressed: () {
              addBankAccountVM.validateDetails(widget.payViaUPI);
            },
            backgroundColor: buttonColor,
            borderRadius: 16),
      ),
    );
  }

  Widget addBank() {
    return   SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.sp, 40.sp, 24.sp, 24.sp),
        child: Consumer<AddBankAccountVM>(
          builder: (context, value, child) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              commonBack(key: ValueKey("back_key"), isLastScreen: false),
              SizedBox(
                height: 20.sp,
              ),
              Text(
                AppLocalizations.of(context)!.add_bank_for_mutual_fund,
                style: textTheme().titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 28.0.sp,
                    height: 0,
                    color: setColor(
                        light: lightTextColor, dark: darkTextColor)),
              ),

              SizedBox(
                height: 4.sp,
              ),
              Text(
                AppLocalizations.of(context)!
                    .please_enter_your_bank_account_details,
                style: textTheme().bodyLarge?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 14.0.sp,
                    height: 0,
                    color: setColor(
                        light: lightBodyTextColor,
                        dark: darkBodyTextColor)),
              ),
              SizedBox(
                height: 20.sp,
              ),
              FocusScope(
                child: Focus(
                  onFocusChange: (focus) {
                    if (mounted) {
                      setState(() {
                        if (addBankAccountVM.isOpenName == true) {
                          Future.delayed(const Duration(milliseconds: 50),
                                  () {
                                if (mounted) {
                                  setState(() {
                                    addBankAccountVM.isOpenName = false;
                                  });
                                }
                              });
                        } else {
                          addBankAccountVM.isOpenName = true;
                        }
                      });
                    }
                  },
                  child: HintInsideTextField(
                    key: const ValueKey("account_holder_name"),
                    title:
                    AppLocalizations.of(context)!.account_holders_name,
                    maxLength: 35,
                    focusNode: nameNode,
                    controller: addBankAccountVM.nameController,
                    isError: addBankAccountVM.isValidationName(),
                    isOpen: addBankAccountVM.isOpenName,
                    hint: AppLocalizations.of(context)!.eg_john_doe,
                    showValidation: addBankAccountVM.isErrorName,
                    inputType: TextInputType.text,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                      RegExp(r'[a-zA-Z ]'))
                    ],
                    callback: (value) {
                      print(addBankAccountVM.isErrorName);
                      if (mounted) {
                        setState(() {
                          if (value.isEmpty) {
                            addBankAccountVM.isErrorName = true;
                          } else {
                            addBankAccountVM.isErrorName = false;
                          }
                        });
                      }
                    },
                  ),
                ),
              ),
              // CustomTextFormField(
              //   controller: addBankAccountVM.nameController,
              //   hint: AppLocalizations.of(context)!.eg_john_doe,
              //   heading:  AppLocalizations.of(context)!.account_holders_name,
              //   // validator: ,
              // ),
              SizedBox(
                height: 12.sp,
              ),
              FocusScope(
                child: Focus(
                  onFocusChange: (focus) {
                    if (mounted) {
                      setState(() {
                        if (addBankAccountVM.isOpenAccountNumber == true) {
                          Future.delayed(const Duration(milliseconds: 50),
                                  () {
                                if (mounted) {
                                  setState(() {
                                    addBankAccountVM.isOpenAccountNumber =
                                    false;
                                  });
                                }
                              });
                        } else {
                          addBankAccountVM.isOpenAccountNumber = true;
                        }
                      });
                    }
                  },
                  child: HintInsideTextField(
                    key: const ValueKey("account_number"),
                    title: AppLocalizations.of(context)!.account_number,
                    focusNode: accountNumberNode,
                    controller: addBankAccountVM.accountNumberController,
                    isError:
                    addBankAccountVM.isValidationAccountNumber(),
                    isOpen: addBankAccountVM.isOpenAccountNumber,
                    hint: "XXXXXXXXXXXX",
                    showValidation: addBankAccountVM.isErrorAccountNumber,
                    inputType: TextInputType.number,
                    maxLength: 16,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly
                    ],
                    callback: (value) {
                      if (mounted) {
                        setState(() {
                          if (value.isEmpty) {
                            addBankAccountVM.isErrorAccountNumber = true;
                          } else {
                            addBankAccountVM.isErrorAccountNumber = false;
                          }
                        });
                      }
                    },
                  ),
                ),
              ),
              SizedBox(
                height: 12.sp,
              ),
              FocusScope(
                child: Focus(
                  onFocusChange: (focus) {
                    if (mounted) {
                      setState(() {
                        if (addBankAccountVM.isOpenIfsc == true) {
                          Future.delayed(const Duration(milliseconds: 50),
                                  () {
                                if (mounted) {
                                  setState(() {
                                    addBankAccountVM.isOpenIfsc = false;
                                  });
                                }
                              });
                        } else {
                          addBankAccountVM.isOpenIfsc = true;
                        }
                      });
                    }
                  },
                  child: HintInsideTextField(
                    key: const ValueKey("ifsc_code"),
                    title: AppLocalizations.of(context)!.ifsc_code,
                    focusNode: ifscNode,
                    maxLength: 11,
                    controller: addBankAccountVM.ifscController,
                    isError: addBankAccountVM.isValidationIFSC(),
                    isOpen: addBankAccountVM.isOpenIfsc,
                    hint: "XXXXXXXX",
                    showValidation: addBankAccountVM.isErrorIfsc,
                    inputType: TextInputType.text,
                     inputFormatters: [
                       UpperCaseTextFormatter(),
                     ],
                    callback: (value) {
                      if (mounted) {
                        setState(() {
                          if (value.isEmpty) {
                            addBankAccountVM.isErrorIfsc = true;
                          } else {
                            addBankAccountVM.isErrorIfsc = false;
                          }
                        });
                      }
                    },
                  ),
                ),
              ),
              /*Visibility(
                  visible: ,
                  child: child)*/
            ],
          ),
        ),
      ),
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return newValue.copyWith(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
