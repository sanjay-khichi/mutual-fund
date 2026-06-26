import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_app_bar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/add_upi_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/submitted_detail.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/transacion_error_page.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';

class PaymentInstructionPage extends StatefulWidget {
  final String upiId;
  final String orderId;

  const PaymentInstructionPage({super.key, required this.upiId, required this.orderId});

  @override
  State<PaymentInstructionPage> createState() => _PaymentInstructionPageState();
}

class _PaymentInstructionPageState extends State<PaymentInstructionPage> {
  late AddUpiVm addUpiVm;

  int minutes = 5;
  int seconds = 0;
  late Timer timer;
  late Timer apiCallTimer;

  @override
  void initState() {
    super.initState();
    addUpiVm = AddUpiVm();
    startTimer();
    startApiCalls();
  }

  @override
  void dispose() {
    timer.cancel();
    apiCallTimer.cancel();
    super.dispose();
  }

  void startApiCalls() {
    const duration = Duration(seconds: 15);
    apiCallTimer = Timer.periodic(duration, (Timer t) {
      addUpiVm.fetchPaymentStatusCallbackApi(orderId: widget.orderId).then((value) {
        if (value.status! && value.data != null && value.data!.orderId == widget.orderId) {
          timer.cancel();
          if (value.data?.statusMessage?.toLowerCase() == 'transaction failed') {
            CustomNavigation.pushNamed(TransactionErrorPage(
                title: AppLocalizations.of(context)!.something_went_wrong,
                msg:
                    ' ${AppLocalizations.of(context)!.your_one_time_order_of} ₹${value.data?.amountObject?.amount ?? ''} ${AppLocalizations.of(context)!.could_not_place_please_try_after_some_time}'));
          } else if (value.data?.statusMessage?.toLowerCase() == 'transaction successful') {
            CustomNavigation.pushNamed(InvestmentSubmittedPage(value: value));
          }
        }
      });
    });
  }

  void startTimer() {
    const oneSecond = Duration(seconds: 1);
    timer = Timer.periodic(oneSecond, (Timer t) {
      setState(() {
        if (minutes == 0 && seconds == 0) {
          timer.cancel();
          // You can add any action you want when the timer reaches 0
        } else if (seconds == 0) {
          minutes--;
          seconds = 59;
        } else {
          seconds--;
        }
      });
    });
  }


  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        }

      },
      child: Scaffold(
        appBar: commonAppBar(isBackButton: false, context: context, actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: SizedBox(
              width: MediaQuery.of(context).size.width - 148,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    AppLocalizations.of(context)!.approve_payment_within,
                    style: textTheme().titleMedium!.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: setColor(light: lightTextColor, dark: darkTextColor)),
                  ),
                  Text(
                    '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')} mins',
                    style: textTheme().titleLarge?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: setColor(light: lightTextColor, dark: darkTextColor)),
                  ),
                ],
              ),
            ),
          ),
        ],),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(24,18,24,24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
              AppLocalizations.of(context)!.open_your_upi_app_and_complete_the_payment,
                  style: textTheme().titleLarge?.copyWith(
                      fontSize: 28.sp,
                      height: 0,
                      fontWeight: FontWeight.w800,
                      color: setColor(light: lightTextColor, dark: darkTextColor))),
              SizedBox(height: 8.sp),
              Text('${AppLocalizations.of(context)!.your_upi_id} ${widget.upiId}',
                  style: textTheme().titleMedium?.copyWith(
                      fontSize: 14.sp,
                      height: 0,
                      fontWeight: FontWeight.w500,
                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
              SizedBox(height: 32.sp),
              Container(
                padding:  EdgeInsets.all(12.0.sp),
                decoration: BoxDecoration(
                    color: setColor(light: pureWhite, dark: purplyblue),
                    borderRadius:  BorderRadius.all(Radius.circular(16.sp)),
                    border:
                        Border.all(color: setColor(dark: darkBorderMuteColor, light: lightBorderMuteColor))),
                child: Row(
                  children: [
                    Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_instruction_img_one_png,
                        height: 60.sp),
                     SizedBox(width: 10.sp),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                          AppLocalizations.of(context)!.step_one,
                              style: textTheme().bodySmall?.copyWith(
                                  fontSize: 14.sp,
                                  height: 0,
                                  fontWeight: FontWeight.w400,
                                  color: setColor(light: lightCaptionTextColor, dark: darkCaptionTextColor))),
                           SizedBox(height: 8.sp),
                          Text(
                            AppLocalizations.of(context)!.open_app_linked_with_your_upi_id,
                            style: textTheme().bodyMedium?.copyWith(
                                fontSize: 14.sp,
                                height: 0,
                                fontWeight: FontWeight.w600,
                                color: setColor(light: lightTextColor, dark: darkTextColor)),
                            overflow: TextOverflow.clip,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30,width: 50,
                    )
                  ],
                ),
              ),
               SizedBox(height: 16.sp),
              Container(
                padding:  EdgeInsets.all(12.sp),
                decoration: BoxDecoration(
                    color: setColor(light: pureWhite, dark: purplyblue),
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                    border:
                        Border.all(color: setColor(dark: darkBorderMuteColor, light: lightBorderMuteColor))),
                child: Row(
                  children: [
                    Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_instruction_two_png,
                        height: 60.sp),
                     SizedBox(width: 8.sp),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.step_two,
                            style: textTheme().bodySmall?.copyWith(
                                fontSize: 14.sp,
                                height: 0,
                                fontWeight: FontWeight.w400,
                                color: setColor(light: lightCaptionTextColor, dark: darkCaptionTextColor)),
                          ),
                           SizedBox(height: 8.sp),
                          Text(
                            AppLocalizations.of(context)!.complete_the_payment_request_by_entering_the_upi_pin,
                            style: textTheme().bodyMedium?.copyWith(
                                fontSize: 14.sp,
                                height: 0,
                                fontWeight: FontWeight.w600,
                                color: setColor(light: lightTextColor, dark: darkTextColor)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 28.0),
                  child: Text(
                    AppLocalizations.of(context)!.please_dont_press_back_until_the_transaction_is_complete,
                    textAlign: TextAlign.center,
                    style: textTheme().titleMedium?.copyWith(
                        color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                        fontSize: 14.sp,
                        height: 0,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
              Spacer(),
            ],
          ),
        ),
        /*floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 28.0),
          child: Text(
            AppLocalizations.of(context)!.please_dont_press_back_until_the_transaction_is_complete,
            textAlign: TextAlign.center,
            style: textTheme().titleMedium?.copyWith(
                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                fontSize: 14,
                fontWeight: FontWeight.w400),
          ),
        ),*/
      ),
    );
  }
}
