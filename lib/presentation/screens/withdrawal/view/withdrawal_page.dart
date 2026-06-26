import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/common_app_bar.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/custom_checkbox.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/withdraw_detail_resp.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/view_model/withdraw_money_vm.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/widgets/instant_withdrawal_sheet_widget.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/widgets/investment_detail_sheet_widget.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/widgets/convertion_textfeild.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/widgets/withdrawal_detail_sheet_widget.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../mixpanel.dart';

class WithdrawalPage extends StatefulWidget {
  final String invested, current, appreciateId,mfId,units;
  final num currentNav;
  final WithdrawDetail withdrawDetailResponse;

  const WithdrawalPage(
      {super.key,
      required this.invested,
      required this.current,
      required this.withdrawDetailResponse,
      required this.appreciateId,
      required this.mfId,
      required this.units,
      required this.currentNav
      });

  @override
  State<WithdrawalPage> createState() => _WithdrawalPageState();
}

class _WithdrawalPageState extends State<WithdrawalPage> {
  late WithdrawMoneyVm withdrawMoneyVm;

  @override
  void initState() {
    withdrawMoneyVm = WithdrawMoneyVm();
    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((timeStamp) {
      //withdrawMoneyVm.getFundDetailsInitials(widget.appreciateId);
      withdrawMoneyVm.getFundDetailsInitials(widget.appreciateId);
    });
    super.initState();
  }

  bool isFocused() {
    if (withdrawMoneyVm.amountFocusNode.hasFocus || withdrawMoneyVm.unitFocusNode.hasFocus) {
      return true;
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return ChangeNotifierProvider<WithdrawMoneyVm>(
      create: (_) => withdrawMoneyVm,
      builder: (context, child) => Consumer<WithdrawMoneyVm>(builder: (context, value, child) {
        final double? currentAmt = widget.current != null ? double.tryParse(widget.current) : null;
        final NumberFormat formatter = NumberFormat('#,##0.00');
        final NumberFormat formattedForWithdrawAmt = NumberFormat('#,##0');
        final String formattedCurrent = currentAmt != null ? formatter.format(currentAmt) : '0.00';
        final String formattedNumber = withdrawMoneyVm.minWithdrawalAmount != null
            ? formattedForWithdrawAmt.format(withdrawMoneyVm.minWithdrawalAmount)
            : '0.00';
        return Scaffold(
        //  resizeToAvoidBottomInset: false,
          backgroundColor: setColor(light: lightScaffoldBackground, dark: darkFillBackground),
          appBar: commonAppBar(
              context: context,
              onTap: () {
                Navigator.pop(context);
              },
              actions: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      available,
                      style: textTheme().titleMedium!.copyWith(
                          fontSize: 14.sp,
                          color: setColor(light: lightTextColor, dark: darkTextColor),
                          fontWeight: FontWeight.w500),
                    ),
                    Text(
                     "₹$formattedCurrent",
                      style: textTheme().titleSmall!.copyWith(
                          fontSize: 14.sp,
                          color: setColor(light: lightTextColor, dark: darkTextColor),
                          fontWeight: FontWeight.w800),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 24.0, left: 6.0),
                      child: InkWell(
                        key: const ValueKey('invest_info'),
                        onTap: () {
                          commonMutualFundsBottomSheet(context,
                              bgColor: setColor(light: lightCardColor, dark: darkCardColor),
                              child: OneInvestmentDetailWidget(widget.invested, widget.current),
                              showTitle: false);
                        },
                        child: Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_info_png,
                            height: 16.sp, width: 16.sp),
                      ),
                    ),
                  ],
                ),
              ]),
          body: CommonResponse(
            responseData: value.fundDetailResponse,
            shimmerEffect: shimmerWidget(),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: [
                        Text(
                          withdrawMoney,
                          style: textTheme().titleLarge!.copyWith(
                              fontSize: 28.sp,
                              color: setColor(light: lightTextColor, dark: darkTextColor),
                              fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$minAmount ₹$formattedNumber',
                          style: textTheme().bodyLarge!.copyWith(
                              fontSize: 12.sp,
                              color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                              fontWeight: FontWeight.w400),
                        ),
                        const SizedBox(height: 28),
                        Stack(
                          children: [
                            //if (widget.withdrawDetailResponse.data?.withdrawalDetails?.instantWithdrawal == true)
                              Container(
                                width: size.width,
                                height: 60,
                                padding: const EdgeInsets.only(left: 10, right: 10),
                                decoration: BoxDecoration(
                                  color: setColor(light: instantWithdrawLightBackground, dark: instantWithdrawDarkBackground),
                                  borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          Assets.packages_mf_flutter_icons_withdraw_instant_withdraw_png,
                                          color: setColor(
                                              light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                                        ),
                                        const SizedBox(width: 10),
                                        Text(instantWithdrawAvailable,
                                            style: textTheme().bodyLarge!.copyWith(
                                                fontSize: 12.sp,
                                                color: setColor(
                                                    light: lightCaptionTextColor, dark: darkCaptionTextColor),
                                                fontWeight: FontWeight.w700)),
                                      ],
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        instantWithdrawalSheetWidget(context);
                                      },
                                      child: Image.asset(
                                        Assets.packages_mf_flutter_icons_withdraw_instant_withdraw_info_png,
                                        color: setColor(
                                            light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Container(
                              padding: const EdgeInsets.only(bottom: 20, left: 21, right: 21, top: 16),
                              margin: widget.withdrawDetailResponse.data?.withdrawalDetails?.instantWithdrawal == true
                                      ? const EdgeInsets.only(top: 50)
                                      : EdgeInsets.zero,
                              width: size.width,
                              decoration: BoxDecoration(
                                boxShadow: <BoxShadow>[
                                  BoxShadow(
                                    blurRadius: 20.0,
                                    offset: const Offset(0, 2),
                                    color: boxShadowColor,
                                  ),
                                ],
                                color: setColor(light: lightCardColor, dark: lightCardColor),
                                borderRadius: const BorderRadius.all(Radius.circular(16)),
                              ),
                              child: textFieldArea(context, value),
                            ),
                          ],
                        ),


                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          floatingActionButton: withdrawButton(value),

        );
      }),
    );
  }

  withdrawButton(WithdrawMoneyVm value) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (value.isErrorAmount == true)
          Padding(
            padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 12.0),
            child: Text(value.errorToDisplay,
                style: textTheme().titleMedium!.copyWith(
                    fontSize: 14.sp,
                    color: setColor(light: lightWarningTextColor, dark: darkWarningTextColor),
                    fontWeight: FontWeight.w500)),
          ),

        CommonResponse(
          responseData: value.fundDetailResponse,
          noDataWidget: SizedBox.shrink(),
          shimmerEffect: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
              child: Container(
                height: 55,
                decoration: BoxDecoration(
                  color: setColor(light: lightTitleColor, dark: darkTitleColor),
                  borderRadius: BorderRadius.circular(isFocused() ? 0 : 16),
                ),
                width: MediaQuery.sizeOf(context).width,
                child: Center(
                  child: Container(
                    width: 150,
                    height: 55,
                  ),
                ),
              ),
            ),
          ),
              child: InkWell(
                key: const ValueKey('withdraw_button'),
                  onTap: () {

                    if (value.validate(widget.current)) {
                      commonMutualFundsBottomSheet(context,
                          bgColor: setColor(light: lightCardColor, dark: darkCardColor),
                          child: WithdrawalDetailSheetWidget(
                            amount: value.amountController.text,
                            unit: value.unitController.text,
                            isFullWithdraw: withdrawMoneyVm.isFullWithdraw,
                            mfId: widget.mfId,
                            isAmountConverted: withdrawMoneyVm.isLastModifiedAmount,
                            responseWithdraw: widget.withdrawDetailResponse,
                            isUnit:  isUnitSelected ,
                          ),
                          showTitle: false);
                    }
                  },
                  child: Padding(
                    padding:
                        isFocused() ? EdgeInsets.zero : const EdgeInsets.only(left: 15, right: 15, bottom: 15),
                    child: Container(
                      height: 55,
                      decoration: BoxDecoration(
                          color: setColor(light: lightTitleColor, dark: darkTitleColor),
                          borderRadius: BorderRadius.circular(isFocused() ? 0 : 16)),
                      width: MediaQuery.sizeOf(context).width,
                      child: Center(
                          child: Text(
                        withdrawSmall,
                        style: textTheme()
                            .titleMedium
                            ?.copyWith(color: setColor(light: lightFillBackground, dark: darkFillBackground)),
                      )),
                    ),
                  ),
                ),
            )
      ],
    );
  }

  bool isUnitSelected = false;

  Widget textFieldArea(BuildContext context, WithdrawMoneyVm value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          withdrawMoneyVm.getTitleText(),
          style: textTheme().titleSmall!.copyWith(
              fontSize: 14.sp,
              color: setColor(light: lightTextColor, dark: darkTextColor),
              fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 20),
        Stack(
          alignment: Alignment.center,
          children: [
            Column(
              children: [
                CustomTextFieldForUnitAmount(
                  key: const ValueKey('amount_text_field'),
                  controller: value.amountController,
                  hintText: '₹0.00',
                  focusNode: value.amountFocusNode,
                  suffixText: amount,
                  onTappedOutSie: (event) {
                   /* value.isLastModifiedAmount = true;
                    value.isAmountFocusedForUI = false;
                    withdrawMoneyVm.color1 = setColor(light: lightInActiveColor, dark: darkInActiveColor);
                    withdrawMoneyVm.color2 = setColor(light: lightInActiveColor, dark: darkInActiveColor);
                    FocusScope.of(context).unfocus();
                    setState(() {});*/
                    FocusScope.of(context).unfocus();
                  },
                  onTapped: () {
                    value.isFullWithdraw=false;
                    if (!value.isFullWithdraw) {
                      value.changeFocus(false, context);
                      setState(() {
                        isUnitSelected = false;
                      });
                    }
                    MixPanel.mixpanelTrack('Done', true, 'withdrawal screen',
                        extraData: {'action': 'enter withdrawal amount'});
                  },
                  isFocused: withdrawMoneyVm.isAmountFocusedForUI,
                  isError: value.isErrorAmount,
                  onSubmitted: (val) {
                    setState(() {
                      value.errorToDisplay = "";
                      value.isErrorAmount = false;
                    });
                  },
                  onChanged: (s) {
                    String givenString = s.toString();

                    // Split the given string into integer and decimal parts
                    List<String> parts = givenString.split('.');
                    String integerPart = parts[0];

                    // If the integer part exceeds 9 digits, truncate it
                    print("=========integerPart=======");
                    print(integerPart);
                    if (integerPart.replaceAll(",", "").replaceAll("₹", "").length > 9) {
                      integerPart = integerPart.substring(0, 13);
                      givenString = parts.length > 1 ? '$integerPart.${parts[1]}' : integerPart;
                    }

                    if (value.amountController.text.length == 0 || value.amountController.text.length == 1) {
                      value.unitController.text = "0.0";
                    }
                    try {
                      double longVal;
                      if (givenString.contains(",")) {
                        givenString = givenString.replaceAll(",", "");
                      }
                      if (givenString.contains("\u20B9")) {
                        givenString = givenString.replaceAll("\u20B9", "");
                      }
                      if (givenString.isNotEmpty) {
                        longVal = double.parse(givenString);
                        NumberFormat formatter = NumberFormat("##,##,##,###.##");
                        String formattedString = formatter.format(longVal);

                        if (s.toString().endsWith(".0")) {
                          formattedString += ".0";
                        } else if (s.toString().endsWith(".00")) {
                          formattedString += ".00";
                        } else if (s.toString().contains(".") && s.toString().endsWith("0")) {
                          formattedString += "0";
                        }

                        if (givenString.trim().contains(".") && !formattedString.contains(".")) {
                          value.amountController.text = "\u20B9$formattedString.";
                        } else {
                          value.amountController.text = "\u20B9$formattedString";
                        }
                      }
                      value.amountController.selection = TextSelection.fromPosition(
                          TextPosition(offset: value.amountController.text.length));

                      value.isErrorAmount = false;
                      value.isErrorUnit = false;

                      try {
                        var amount = value.amountController.text.replaceAll('₹', '').replaceAll(',', '');
                        String givenString = amount;
                        double enteredAmount = double.parse(givenString);
                        double minWithdrawalUnits = withdrawMoneyVm.minWithdrawalUnits;

                        print("========minWithdrawalUnits=====");
                        print(enteredAmount);
                        print(minWithdrawalUnits);
                        // conversion
                        double convertedUnit = (enteredAmount / widget.currentNav).toPrecision(4);
                        setState(() {
                          value.unitController.text = convertedUnit.toString();
                          print(value.unitController.text);
                          print("========isUnit=====");
                          print(value.isUnit);
                          value.isUnit = false;
                        });
                      } catch (e) {
                        print(e.toString());
                      }
                    } catch (e) {
                      print(e.toString());
                    }
                  },

                  // onChanged: (s) {
                  //   String givenString = s.toString();
                  //   if (value.amountController.text.length == 0 || value.amountController.text.length == 1) {
                  //     value.unitController.text = "0.0";
                  //   }
                  //   try {
                  //     double longVal;
                  //     if (givenString.contains(",")) {
                  //       givenString = givenString.replaceAll(",", "");
                  //     }
                  //     if (givenString.contains("\u20B9")) {
                  //       givenString = givenString.replaceAll("\u20B9", "");
                  //     }
                  //     if (givenString.isNotEmpty) {
                  //       longVal = double.parse(givenString);
                  //       NumberFormat formatter = NumberFormat("##,##,##,###.##");
                  //       String formattedString = formatter.format(longVal);
                  //
                  //       if (s.toString().endsWith(".0")) {
                  //         formattedString += ".0";
                  //       } else if (s.toString().endsWith(".00")) {
                  //         formattedString += ".00";
                  //       } else if (s.toString().contains(".") && s.toString().endsWith("0")) {
                  //         formattedString += "0";
                  //       }
                  //
                  //       if (givenString.trim().contains(".") && !formattedString.contains(".")) {
                  //         value.amountController.text = "\u20B9$formattedString.";
                  //       } else {
                  //         value.amountController.text = "\u20B9$formattedString";
                  //       }
                  //     }
                  //     value.amountController.selection = TextSelection.fromPosition(
                  //         TextPosition(offset: value.amountController.text.length));
                  //
                  //     value.isErrorAmount = false;
                  //     value.isErrorUnit = false;
                  //
                  //     try {
                  //       var amount = value.amountController.text.replaceAll('₹', '').replaceAll(',', '');
                  //       String givenString = amount;
                  //       double enteredAmount = double.parse(givenString);
                  //       double minWithdrawalUnits = withdrawMoneyVm.minWithdrawalUnits;
                  //
                  //       print("========minWithdrawalUnits=====");
                  //       print(enteredAmount);
                  //       print(minWithdrawalUnits);
                  //       // conversion
                  //       double convertedUnit = (enteredAmount / widget.currentNav).toPrecision(4);
                  //       setState(() {
                  //         value.unitController.text = convertedUnit.toString();
                  //         print(value.unitController.text);
                  //         print("========isUnit=====");
                  //         print(value.isUnit);
                  //         value.isUnit = false;
                  //       });
                  //     } catch (e) {
                  //       print(e.toString());
                  //     }
                  //   } catch (e) {
                  //     print(e.toString());
                  //   }
                  // },
                ),
                const SizedBox(height: 20),
                CustomTextFieldForUnitAmount(

                  key: const ValueKey('unit_text_field'),
                  controller: value.unitController,
                  hintText: '0.0',
                  suffixText: unit,
                  focusNode: value.unitFocusNode,
                  isFocused: withdrawMoneyVm.isUnitFocusedForUI,
                  isError: value.isErrorUnit,
                  onTappedOutSie: (event) {
                    FocusScope.of(context).unfocus();
                   /* value.isLastModifiedAmount = false;
                    withdrawMoneyVm.color1 = setColor(light: lightInActiveColor, dark: darkInActiveColor);
                    withdrawMoneyVm.color2 = setColor(light: lightInActiveColor, dark: darkInActiveColor);
                    withdrawMoneyVm.isUnitFocusedForUI = false;
                    FocusScope.of(context).unfocus();
                    setState(() {});*/
                  },
                  onTapped: () {
                    value.isFullWithdraw=false;
                    if (!value.isFullWithdraw) {
                      value.changeFocus(true, context);
                    }
                    setState(() {
                      isUnitSelected = true;
                    });
                    MixPanel.mixpanelTrack('Done', true, 'withdrawal screen',
                        extraData: {'action': 'enter units'});
                  },
                  onSubmitted: (val) {
                    setState(() {
                      value.errorToDisplay = "";
                      value.isErrorUnit = false;
                    });
                  },
                  onChanged: (s) {
                    String givenString = s.toString();

                    if (value.unitController.text.length == 0 || value.unitController.text.length == 1) {
                      value.amountController.text = "₹0.0";
                    }


                    try {
                      double longVal;
                      if (givenString.contains(",")) {
                        givenString = givenString.replaceAll(",", "");
                      }
                      if (givenString.contains("\u20B9")) {
                        givenString = givenString.replaceAll("\u20B9", "");
                      }
                      if (givenString.isNotEmpty) {
                        longVal = double.parse(givenString);
                        NumberFormat formatter = NumberFormat("##,##,##,###.##");
                        String formattedString = formatter.format(longVal);

                        if (s.toString().endsWith(".0")) {
                          formattedString += ".0";
                        } else if (s.toString().endsWith(".00")) {
                          formattedString += ".00";
                        } else if (s.toString().contains(".") && s.toString().endsWith("0")) {
                          formattedString += "0";
                        }

                        if (givenString.trim().contains(".") && !formattedString.contains(".")) {
                          value.amountController.text = "\u20B9$formattedString.";
                        } else {
                          value.amountController.text = "\u20B9$formattedString";
                        }
                      }
                      value.isErrorAmount = false;
                      value.isErrorUnit = false;

                      value.amountController.selection = TextSelection.fromPosition(
                          TextPosition(offset: value.amountController.text.length));

                      try {
                        var amount = value.amountController.text.replaceAll('₹', '').replaceAll(',', '');
                        String givenString = amount;
                        double enteredAmount = double.parse(givenString);
                        double minWithdrawalUnits = withdrawMoneyVm.minWithdrawalUnits;
                        double convertedAmount = (enteredAmount * widget.currentNav).toPrecision(4);
                        setState(() {
                          amount = '$convertedAmount';
                          value.amountController.text = "₹$amount";
                          value.isUnit = true;
                          print("========isUnit=====");
                          print(value.isUnit);
                        });
                      } catch (e) {
                        print(e.toString());
                      }
                    } catch (e) {
                      print(e.toString());
                    }
                  },
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(9),
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,4}')),],
                ),
              ],
            ),
            GestureDetector(
              key: const ValueKey('changeFocusImg'),
              onTap: () {
                value.changeFocusImg();
              },
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: setColor(light: lightFillBackground, dark: darkFillBackground),
                    boxShadow: [
                      BoxShadow(
                        color: greyColor.withOpacity(0.5), // The shadow color with alpha (opacity)
                        blurRadius: 16, // Spread of the shadow
                        offset: const Offset(0, 0), // Offset of the shadow (x, y)
                      ),
                    ]),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(Assets.packages_mf_flutter_icons_withdraw_arrow_rl_svg,
                          colorFilter: ColorFilter.mode(withdrawMoneyVm.color1, BlendMode.srcIn)),
                      const SizedBox(
                        height: 4,
                      ),
                      SvgPicture.asset(Assets.packages_mf_flutter_icons_withdraw_arrow_lr_svg,
                          colorFilter: ColorFilter.mode(withdrawMoneyVm.color2, BlendMode.srcIn)),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        Row(
          children: [
            CustomCheckBox(
                key: const ValueKey('withdraw_all_check'),
                checkedIconColor: setColor(light: lightInActiveColor, dark: lightInActiveColor),
                borderColor: setColor(light: lightInActiveColor, dark: lightInActiveColor),
                value: value.isFullWithdraw,
                onChanged: (val) {
                  setState(() {
                    value.isFullWithdraw = !value.isFullWithdraw;
                    if (value.isFullWithdraw) {
                      value.amountController.text = "₹${widget.current.toString()}";
                      value.amountController.selection = TextSelection.fromPosition(
                          TextPosition(offset: value.amountController.text.length));
                      value.unitController.text = "";
                      value.unitController.selection =
                          TextSelection.fromPosition(TextPosition(offset: value.unitController.text.length));
                      withdrawMoneyVm.isAmountFocusedForUI = false;
                      withdrawMoneyVm.isUnitFocusedForUI = false;
                      try {
                        var amount = value.amountController.text.replaceAll('₹', '').replaceAll(',', '');
                        String givenString = amount;
                        double enteredAmount = double.parse(givenString);
                        double minWithdrawalUnits = withdrawMoneyVm.minWithdrawalUnits;

                        // conversion
                        double convertedAmount = enteredAmount * minWithdrawalUnits;
                        setState(() {
                          amount = '$convertedAmount';
                        });
                        value.unitController.text = widget.units;
                      } catch (e) {
                        print(e.toString());
                      }
                    } else{
                      value.amountController.text = "";
                      value.unitController.text = "";
                    }
                  });
                }),
            Text(
              withdrawAll,
              style: textTheme().bodyMedium!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                  color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
            )
          ],
        )
      ],
    );
  }

  Widget shimmerWidget() {
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              margin: const EdgeInsets.only(top: 50,left: 20),
              decoration: BoxDecoration(
                color: setColor(light: lightCardColor, dark: lightCardColor),
              ),
              child: Container(
                height: 50,
                width: size.width - 100,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              margin: const EdgeInsets.only(left:20),
              decoration: BoxDecoration(
                color: setColor(light: lightCardColor, dark: lightCardColor),
              ),
              child: Container(
                height: 30,
                width: size.width - 150,
              ),
            ),
          ),
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              padding: const EdgeInsets.only(bottom: 20, left: 21, right: 21),
              margin: const EdgeInsets.all(20),
              width: size.width,
              decoration: BoxDecoration(
                color: setColor(light: lightCardColor, dark: lightCardColor),
                borderRadius: const BorderRadius.all(Radius.circular(16)),
              ),
              child: textFieldArea(context, WithdrawMoneyVm()),
            ),
          ),
        ],
      ),
    );
  }
}
