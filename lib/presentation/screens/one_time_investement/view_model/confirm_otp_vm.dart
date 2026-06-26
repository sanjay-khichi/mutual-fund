// import 'dart:async';
// import 'package:flutter/cupertino.dart';
// import 'package:mf_flutter/presentation/common/strings.dart';
// import 'package:mf_flutter/presentation/screens/nominee/model/add_nominee_body.dart';
// import 'package:mf_flutter/presentation/screens/one_time_investement/model/one_time_req_model.dart';
// import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/upi_page.dart';
// import 'package:mf_flutter/presentation/screens/start_sip/views/sip_success_page.dart';
// import 'package:mf_flutter/presentation/utils/loader.dart';
// import '../../../common/snackbar/snackbar.dart';
// import '../../../utils/navigation.dart';
// import '../../nominee/model/nominee_response.dart';
// import '../../nominee/model/opt_out_resp_model.dart';
// import '../model/one_time_response.dart';
// import '../model/verify_otp_model.dart';
// import '../model/verify_otp_req.dart';
// import '../service/confirm_sc.dart';
// import '../../nominee/service/nominee_get_sc.dart';
// import '../views/screens/one_time_investment_page.dart';
// import '../views/screens/success_page.dart';
//
// class ConfirmOtpVM extends ChangeNotifier {
//   ConfirmSC confirmSC = ConfirmSC();
//   NomineeSC nomineeSC = NomineeSC();
//
//   final FocusNode focusNode = FocusNode();
//   bool isError = false;
//   bool isOpen = false;
//   bool isChecked = false;
//   bool resendEnable = false;
//   TextEditingController textEditingController = TextEditingController();
//   late Stopwatch stopwatch;
//   late Timer timer;
//
//   ErrorModel isValidation() {
//     if (isError == false) {
//       return ErrorModel(isError: false, message: "");
//     } else if (textEditingController.text.length < 6) {
//       return ErrorModel(isError: true, message: "Minimum otp should be 6");
//     } else {
//       return ErrorModel(isError: false, message: "");
//     }
//   }
//
//   String getFormattedTime() {
//     final Duration duration = Duration(minutes: 2) - stopwatch.elapsed;
//     final String minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
//     final String seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
//     return '$minutes:$seconds';
//   }
//
//   onetimeCheckoutRetry(requestId) async {
//     try {
//       final payload = {'request_id': requestId};
//       OneTimeResponseModel response = await confirmSC.resendOTPSC(payload);
//       if (response.status == true) {
//         commonSnackBar("OTP sent!");
//       } else {
//         commonSnackBar(response.message!);
//       }
//     } on Exception {
//       commonSnackBar(somethingWentWrong);
//     }
//   }
//
//   submitOtp(requestId, orderId, OneTimeReqModel? oneTimeReqModel) async {
//     VerifyOtpReq verifyOtpReq = VerifyOtpReq();
//     verifyOtpReq.requestId = requestId;
//     verifyOtpReq.orderId = orderId;
//     verifyOtpReq.step = "verify_otp";
//     verifyOtpReq.otp = textEditingController.text;
//     verifyOtpReq.retry = false;
//
//     try {
//       showLoader();
//       VerifyOtpModel response =
//           await confirmSC.verifyOtpSC(verifyOtpReq.toJson());
//       if (response.status == true) {
//         CustomNavigation.pushNamed(UpiPaymentSelectPage(
//             orderId: response.data?.orderId ?? "",
//             amount: (oneTimeReqModel?.amount ?? "").toString()));
//       } else {
//         commonSnackBar(response.message!);
//       }
//     } on Exception {
//       commonSnackBar(somethingWentWrong);
//     }
//   }
//
//   submitOtpSIP(requestId) async {
//     showLoader();
//     CustomNavigation.pushAndRemoveUntil(SuccessfullyCompletedPageSip(""));
//     // try {
//     //   OptOutResponse response = await confirmSC.optOutFromNomineeSC(requestId, textEditingController.text);
//     //   if (response.status == true) {
//     //     CustomNavigation.pushAndRemoveUntil(SuccessfullyCompletedPage(
//     //         "Nomination Opt out completed", "We've successfully processed your opt out request", ""));
//     //   } else {
//     //     commonSnackBar(response.message!);
//     //   }
//     // } on Exception {
//     //   commonSnackBar(somethingWentWrong);
//     // }
//   }
//
//   submitOtpOptOut(requestId) async {
//     showLoader();
//     try {
//       OptOutResponse response = await confirmSC.optOutFromNomineeSC(
//           requestId, textEditingController.text);
//       if (response.status == true) {
//         CustomNavigation.pushAndRemoveUntil(SuccessfullyCompletedPage(
//             "Nomination Opt out completed",
//             "We've successfully processed your opt out request",
//             ""));
//       } else {
//         commonSnackBar(response.message!);
//       }
//     } on Exception {
//       commonSnackBar(somethingWentWrong);
//     }
//   }
//
//
//
//   submitOtpNomineeAdd(requestId, NomineeItemBody nomineeItemBody) async {
//     try {
//       nomineeItemBody.requestId = requestId;
//       nomineeItemBody.optOutNominee = false;
//       nomineeItemBody.otp = textEditingController.text;
//       nomineeItemBody.step = "confirm_otp";
//
//       debugPrint("nomineeItemBody:");
//       debugPrint(nomineeItemBody.toJson().toString());
//
//       AddGetNomineeResponse response =
//           await nomineeSC.addNomineeSC(nomineeItemBody.toJson());
//       if (response.status == true) {
//         CustomNavigation.pushAndRemoveUntil(SuccessfullyCompletedPage(
//             "Nominee successfully added",
//             "Congratulations! You've successfully added nominee details to your mutual funds account",
//             "oneTimeNominee"));
//       } else {
//         commonSnackBar(response.message!);
//       }
//     } on Exception {
//       commonSnackBar(somethingWentWrong);
//     }
//   }
// }
