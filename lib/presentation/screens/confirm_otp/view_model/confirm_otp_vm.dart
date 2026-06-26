import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/presentation/common/error_model.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view/screens/success_page.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/add_nominee_body.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/one_time_req_model.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/one_time_response.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/verify_otp_model.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/verify_otp_req.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/one_time_investment_page.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/payment_screen_view.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/upi_page.dart';
import 'package:mf_flutter/presentation/screens/start_sip/views/sip_success_page.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/withdraw_response.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/view/withdraw_error_page.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/view/withdrawal_request_submitted_page.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../common/snackbar/snackbar.dart';
import '../../../utils/navigation.dart';
import '../../nominee/model/nominee_response.dart';
import '../../nominee/model/opt_out_resp_model.dart';
import '../../nominee/service/nominee_get_sc.dart';
import '../model/one_time_response.dart';
import '../service/confirm_sc.dart';

enum OTPPageEnum { oneTimeNominee, onBoard, optOut, oneTimeDirect, withDraw, sip }

class ConfirmOtpVM extends ChangeNotifier {
  ConfirmSC confirmSC = ConfirmSC();
  NomineeSC nomineeSC = NomineeSC();

  final FocusNode focusNode = FocusNode();
  bool isError = false;
  bool isOpen = false;
  bool isChecked = false;
  bool resendEnable = false;
  TextEditingController textEditingController = TextEditingController();
  late Stopwatch stopwatch;
  late Timer timer;

  ErrorModel isValidation(BuildContext context) {
    if (isError == false) {
      return ErrorModel(isError: false, message: "");
    } else if (textEditingController.text.length < 6 &&textEditingController.text.length >=1) {
      return ErrorModel(isError: true, message: AppLocalizations.of(context)!.minimum_otp_should_be_six);
    } else if(textEditingController.text == ""){
      return ErrorModel(isError: true, message: AppLocalizations.of(context)!.please_enter_otp);
    }else {
      return ErrorModel(isError: false, message: "");
    }
  }

  String getFormattedTime() {
    final Duration duration = Duration(minutes: 2) - stopwatch.elapsed;
    final String minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    final String seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void onetimeCheckoutRetry(requestId) async {
    // resend
    try {
      final payload = {'request_id': requestId};
      OneTimeResponseModel response = await confirmSC.resendOTPSC(payload);
      if (response.status == true) {
        commonSnackBar("OTP sent!");
      } else {
        commonSnackBar(response.message!);
      }
    } on Exception {
      commonSnackBar(somethingWentWrong);
    }
  }

  void submitOtpOptOut(requestId) async {
    try {
      OptOutResponse response = await confirmSC.optOutFromNomineeSC(requestId, textEditingController.text);
      if (Config.appFlavor == Flavor.DEV) {
        if (textEditingController.text == "999999") {
          CustomNavigation.pushAndRemoveUntil(SuccessfullyCompletedPage(
              "Nomination Opt out completed", "We've successfully processed your opt out request", ""));
        } else if (response.status == true) {
          CustomNavigation.pushAndRemoveUntil(SuccessfullyCompletedPage(
              "Nomination Opt out completed", "We've successfully processed your opt out request.", ""));
        } else {
          commonSnackBar(response.message!);
        }
      } else {
        if (response.status == true) {
          CustomNavigation.pushAndRemoveUntil(SuccessfullyCompletedPage(
              "Nomination Opt out completed", "We've successfully processed your opt out request.", ""));
        } else {
          commonSnackBar(response.message!);
        }
      }
    } on Exception {
      commonSnackBar(somethingWentWrong);
    }
  }

  Future<VerifyOtpModel> submitOtp(requestId, orderId, OneTimeReqModel? oneTimeReqModel) async {
    VerifyOtpReq verifyOtpReq = VerifyOtpReq();
    verifyOtpReq.requestId = requestId;
    verifyOtpReq.orderId = orderId;
    verifyOtpReq.step = "verify_otp";
    verifyOtpReq.product = "mutual_fund";
    verifyOtpReq.orderType = "mf_purchase";
    verifyOtpReq.otp = textEditingController.text;
    verifyOtpReq.retry = false;

    try {
      showLoader();
      VerifyOtpModel response = await confirmSC.verifyOtpSC(verifyOtpReq.toJson());
      print("========response.data?.orderId=");
      print(response.data?.orderId);
      closeLoader();
      if (response.status == true) {
        //notifyListeners();
        CustomNavigation.pushNamed(PaymentScreenView(
            orderId: response.data?.orderId ?? "", amount: (oneTimeReqModel?.amount ?? "").toString()));
        return response;
      } else {
        commonSnackBar(response.message!);
        notifyListeners();
        return VerifyOtpModel(status: false);
      }
    } catch (e) {
      commonSnackBar(somethingWentWrong);
      closeLoader();
      notifyListeners();
      return VerifyOtpModel(status: false);
    }
  }

  void submitOtpSIP(requestId) async {
    showLoader();
    CustomNavigation.pushAndRemoveUntil(SuccessfullyCompletedPageSip(""));
    // try {
    //   OptOutResponse response = await confirmSC.optOutFromNomineeSC(requestId, textEditingController.text);
    //   if (response.status == true) {
    //     CustomNavigation.pushAndRemoveUntil(SuccessfullyCompletedPage(
    //         "Nomination Opt out completed", "We've successfully processed your opt out request", ""));
    //   } else {
    //     commonSnackBar(response.message!);
    //   }
    // } on Exception {
    //   commonSnackBar(somethingWentWrong);
    // }
  }

  void submitOtpNomineeAdd(requestId, NomineeItemBody nomineeItemBody, OTPPageEnum pageEnum) async {
    try {
      nomineeItemBody.requestId = requestId;
      nomineeItemBody.optOutNominee = false;
      nomineeItemBody.otp = textEditingController.text;
      nomineeItemBody.step = "confirm_otp";

      debugPrint("nomineeItemBody:");
      debugPrint(nomineeItemBody.toJson().toString());

      AddGetNomineeResponse response = await nomineeSC.addNomineeSC(nomineeItemBody.toJson());
      if (response.status == true) {
        CustomNavigation.pushAndRemoveUntil(SuccessfullyCompletedPage("Nominee successfully added",
            "Congratulations! You've successfully added nominee details to your mutual funds account", pageEnum == OTPPageEnum.onBoard ? "onBoard":"oneTimeNominee"));
      } else {
        commonSnackBar(response.message!);
      }
    } on Exception {
      commonSnackBar(somethingWentWrong);
    }
  }

  void submitOtpWithdraw(requestId, orderId, bool isAmountConverted,String amount, String unit) async {
    VerifyOtpReq verifyOtpReq = VerifyOtpReq();
    verifyOtpReq.requestId = requestId;
    verifyOtpReq.orderId = orderId;
    verifyOtpReq.step = "verify_otp";
    verifyOtpReq.otp = textEditingController.text;
    verifyOtpReq.retry = false;
    verifyOtpReq.product = 'mutual_fund';
    verifyOtpReq.orderType = 'mf_redemption';
    try {
      WithdrawDetailModel response = await confirmSC.withdrawOtpSC(verifyOtpReq.toJson());
      if (response.status == true) {
        CustomNavigation.pushNamed(WithdrawalRequestSubmittedPage(response.data!,isAmountConverted));
      } else {
        String msg = '';
        if(isAmountConverted){
          msg = '${AppLocalizations.of(NavigationService.navigatorKey.currentState!.context)!.we_could_not_process_unit}$unit ${AppLocalizations.of(NavigationService.navigatorKey.currentState!.context)!.we_could_not_process_unit_1}';
         // msg = 'We could not process your withdrawal order of $unit units. Try again later.';
        }else {
          msg = '${AppLocalizations.of(NavigationService.navigatorKey.currentState!.context)!.we_could_not_process_amount}₹$amount ${AppLocalizations.of(NavigationService.navigatorKey.currentState!.context)!.we_could_not_process_amount_1}';
         // msg = 'We could not process your withdrawal order of ₹$amount. Try again later.';
        }
        CustomNavigation.pushNamed(WithdrawErrorPage(title: AppLocalizations.of(NavigationService.navigatorKey.currentState!.context)!.withdrawal_processing_failed,msg: msg));
      }
    } on Exception {
      commonSnackBar(somethingWentWrong);
    }
  }
}
