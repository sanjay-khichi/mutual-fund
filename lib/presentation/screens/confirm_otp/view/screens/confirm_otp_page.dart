import 'dart:async';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/verify_otp_req.dart';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_app_bar.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/add_nominee_body.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/one_time_req_model.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/widgets/custom_container_form_field.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../mixpanel.dart';

class ConfirmOTPPage extends StatefulWidget {
  final int index;
  final String? requestId;
  final String? orderId;
  final String? mobileNo;
  final NomineeItemBody? nomineeItemBody;
  final OTPPageEnum? pageEnum;
  final OneTimeReqModel? oneTimeReqModel;
  final bool? isFullWithdraw;
  final bool? isAmountConverted;
  final String? amount;
  final String? unit;

  ConfirmOTPPage({
    required this.index,
    this.requestId,
    this.orderId,
    this.mobileNo,
    this.nomineeItemBody,
    this.pageEnum,
    this.oneTimeReqModel,
    this.isFullWithdraw,
    this.isAmountConverted,
    this.amount,
    this.unit,
    Key? key,
  }) : super(key: key);

  @override
  State<ConfirmOTPPage> createState() => _ConfirmOTPPageState();
}

class _ConfirmOTPPageState extends State<ConfirmOTPPage> with TickerProviderStateMixin {
  late ConfirmOtpVM confirmOtpVM;
  FocusNode focusNode = FocusNode();

  @override
  void initState() {
    confirmOtpVM = ConfirmOtpVM();
    confirmOtpVM.stopwatch = Stopwatch()..start();
    _startTimer();
    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((timeStamp) {
      confirmOtpVM.focusNode.requestFocus();
      FocusScope.of(context).requestFocus(focusNode);
    });

    super.initState();
  }

  void _startTimer() {
    confirmOtpVM.stopwatch.start();
    confirmOtpVM.timer = Timer.periodic(Duration(seconds: 1), _onTimerTick);
  }

  @override
  void dispose() {
    confirmOtpVM.timer.cancel();
    focusNode.dispose();
    super.dispose();
  }

  void _onTimerTick(Timer timer) {
    if (confirmOtpVM.stopwatch.elapsed.inSeconds >= 120) {
      timer.cancel();
      confirmOtpVM.resendEnable = true;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        }
        closeLoader();
      },
      child: Scaffold(
        body: Scaffold(
          appBar: commonAppBar(
              context: context,
              onTap: () {
                confirmOtpVM.textEditingController.text = "";
                confirmOtpVM.focusNode.dispose();
                confirmOtpVM.timer.cancel();
                Navigator.pop(context);
                closeLoader();
              }),
          body: Consumer<ConfirmOtpVM>(builder: (context, value, child) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.sp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppLocalizations.of(context)!.confirm_otp,
                      style: textTheme()
                          .titleLarge
                          ?.copyWith(fontSize: 28.sp, fontWeight: FontWeight.w800, height: 0)),
                  SizedBox(height: 4.sp),
                  customRichText(),
                  SizedBox(height: 20.sp),
                  CustomContainerTestField(
                  oneTime: false,
                    focus: focusNode,
                    key: const ValueKey('otp_text_field'),
                    title: AppLocalizations.of(context)!.enter_six_digit_otp,
                    controller: confirmOtpVM.textEditingController,
                    isError: confirmOtpVM.isValidation(context),
                    isOpen: focusNode.hasFocus,
                    callback: () {
                      setState(() {
                        confirmOtpVM.isError = true;
                      });
                    },
                  ),
                  SizedBox(
                    height: 20.sp,
                  ),
                  confirmOtpVM.resendEnable
                      ? InkWell(
                          onTap: () {
                            if (confirmOtpVM.resendEnable) {
                              // Handle resend action
                              setState(() {
                                confirmOtpVM.resendEnable = false;
                                confirmOtpVM.stopwatch.reset();
                                _startTimer();
                                confirmOtpVM.onetimeCheckoutRetry(widget.requestId);
                              });
                            }
                          },
                          child: Text(AppLocalizations.of(context)!.resend_otp,
                              style: textTheme().bodySmall?.copyWith(
                                  fontFamily: 'Manrope',
                                  fontWeight: FontWeight.w500,
                                  height: 0,
                                  fontSize: 14.sp,
                                  color: setColor(light: lightPrimary, dark: darkPrimary))),
                        )
                      : resendOTPSection()
                ],
              ),
            );
          }),
          floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterDocked,
          floatingActionButton: confirmButton(),
        ),
      ),
    );
  }

  Widget confirmButton() {
    return Padding(
      padding: EdgeInsets.all(focusNode.hasFocus ? 0 : 24.0.sp),
      child: CommonElevatedButton(
          key: const ValueKey('confirm_otp_btn'),
          onPressed: () {
            if (confirmOtpVM.textEditingController.text == "") {
              confirmOtpVM.isError = true;
              MixPanel.mixpanelTrack('click proceed', true, 'confirm otp page',
                  extraData: {'action': 'empty OTP'});
              return;
            }
            if (confirmOtpVM.textEditingController.text.length != 6) {
              MixPanel.mixpanelTrack('click proceed', true, 'confirm otp page',
                  extraData: {'action': 'OTP length is not equal to 6'});
              return;
            } else {
              if (widget.pageEnum == OTPPageEnum.optOut) {
                confirmOtpVM.submitOtpOptOut(widget.requestId);
                MixPanel.mixpanelTrack('click proceed', true, 'confirm otp page',
                    extraData: {'action': 'OTP opt out'});
              } else if (widget.pageEnum == OTPPageEnum.onBoard ||
                  widget.pageEnum == OTPPageEnum.oneTimeNominee) {
                confirmOtpVM.submitOtpNomineeAdd(widget.requestId, widget.nomineeItemBody!, widget.pageEnum!);
                MixPanel.mixpanelTrack('click proceed', true, 'confirm otp page',
                    extraData: {'action': 'Proceed add otp nominee'});
              } else if (widget.pageEnum == OTPPageEnum.oneTimeDirect) {
                confirmOtpVM.submitOtp(widget.requestId, widget.orderId, widget.oneTimeReqModel);
                MixPanel.mixpanelTrack('click proceed', true, 'confirm otp page',
                    extraData: {'action': 'Proceed one time direct'});
              } else if (widget.pageEnum == OTPPageEnum.withDraw) {
                confirmOtpVM.submitOtpWithdraw(
                    widget.requestId,
                    widget.orderId,
                    (((widget.isAmountConverted) ?? false) || (widget.isFullWithdraw ?? false)),
                    widget.amount ?? "",
                    widget.unit ?? "");
                MixPanel.mixpanelTrack('click proceed', true, 'confirm otp page',
                    extraData: {'action': 'Proceed with draw'});
              }
            }
          },
          backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
          borderRadius: focusNode.hasFocus ? 0 : 16.sp,
          showBorder: false,
          text: AppLocalizations.of(context)!.confirm,
          textColor: setColor(light: lightFillBackground, dark: darkFillCTA)),
    );
  }

  Widget customRichText() {
    return RichText(
        text: TextSpan(
            text: AppLocalizations.of(context)!.enter_the_otp_sent_to,
            style: textTheme().bodyLarge?.copyWith(
                fontSize: 14.sp,
                height: 0,
                fontWeight: FontWeight.w400,
                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
            children: [
          TextSpan(
            text: widget.mobileNo ?? "",
            style: textTheme().bodyLarge!.copyWith(
                  fontSize: 14.sp,
                  height: 0,
                  fontWeight: FontWeight.w600,
                ),
          )
        ]));
  }

  Widget resendOTPSection() {
    return RichText(
      key: const ValueKey('resend_otp_text'),
      text: TextSpan(
        text: "${AppLocalizations.of(context)!.resend_otp_in} ",
        style: textTheme().bodySmall?.copyWith(
            height: 0,
            fontWeight: FontWeight.w400,
            fontSize: 14.sp,
            color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
        children: [
          TextSpan(
              text: confirmOtpVM.getFormattedTime(),
              style: textTheme().bodySmall?.copyWith(
                  height: 0,
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  color: setColor(light: lightPrimary, dark: darkPrimary))),
        ],
      ),
    );
  }
}
