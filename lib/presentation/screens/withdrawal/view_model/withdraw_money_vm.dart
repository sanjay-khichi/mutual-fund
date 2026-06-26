import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view/screens/confirm_otp_page.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/fund_detail_response.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/withdraw_create_otp_response.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/service/withdraw_money_sc.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class WithdrawMoneyVm extends ChangeNotifier {
  FocusNode amountFocusNode = FocusNode();
  FocusNode unitFocusNode = FocusNode();
  TextEditingController amountController = TextEditingController();
  TextEditingController unitController = TextEditingController();
  Color color1 = setColor(light: lightInActiveColor, dark: darkInActiveColor);
  Color color2 = setColor(light: lightInActiveColor, dark: darkInActiveColor);
  bool isUnit = false;
  bool isErrorAmount = false;
  bool isErrorUnit = false;
  bool isAmountFocusedForUI = false;
  bool isUnitFocusedForUI = false;
  bool isLastModifiedAmount = false;
  String errorToDisplay = '';
  double? minWithdrawalAmount;
  double? withdrawalMultiples;
  double? maxWithdrawalAmount;
  double minWithdrawalUnits = 0;
  double maxWithdrawalUnits = 0;
  WithdrawMoneySC withdrawMoneySC = WithdrawMoneySC();

  bool isFullWithdraw = false;

  bool validate(String currentValue) {
    if (amountController.text == "" && unitController.text == "" ||
        amountController.text == "0.0" ||
        unitController.text == "0.0") {
      changeFocus(false, NavigationService.navigatorKey.currentContext!);
      //FocusScope.of(NavigationService.navigatorKey.currentContext!).requestFocus(amountFocusNode);
      isErrorAmount = true;
      errorToDisplay = AppLocalizations.of(NavigationService.navigatorKey.currentContext!)!.withdrawInfo5;
      notifyListeners();
      return false;
    } else if (amountController.text != "") {
      var amount = amountController.text.replaceAll('₹', '').replaceAll(',', '');
      var unit = unitController.text.replaceAll(',', '');

      if (isAmountFocusedForUI) {
        print("==============withdrawInfo1");
        print(maxWithdrawalUnits);
        print(unit);
        print(currentValue);
        if (maxWithdrawalAmount != null && double.parse(amount) > maxWithdrawalAmount! ||
            double.parse(amount) > double.parse(currentValue)) {
          isErrorAmount = true;
          errorToDisplay = AppLocalizations.of(NavigationService.navigatorKey.currentContext!)!.withdrawInfo1;
          notifyListeners();
          return false;
        }

        if (minWithdrawalAmount != null && double.parse(amount) < minWithdrawalAmount!) {
          isErrorAmount = true;
          errorToDisplay =
              '${AppLocalizations.of(NavigationService.navigatorKey.currentContext!)!.withdrawInfo2} ₹${minWithdrawalAmount?.toStringAsFixed(2) ?? ''}';
          notifyListeners();
          return false;
        }
      } else {
        if (maxWithdrawalUnits != 0 && double.parse(unit) > maxWithdrawalUnits) {
          isErrorUnit = true;
          errorToDisplay = AppLocalizations.of(NavigationService.navigatorKey.currentContext!)!.withdrawInfo3;
          notifyListeners();
          return false;
        }

        if (maxWithdrawalUnits != 0 && double.parse(unit) < minWithdrawalUnits) {
          isErrorUnit = true;
          errorToDisplay = AppLocalizations.of(NavigationService.navigatorKey.currentContext!)!.withdrawInfo4;
          notifyListeners();
          return false;
        }
      }
      //TODO need to fix commented code
      // if (!isAmountValid(double.parse(amount), withdrawalMultiples ?? 0.0)) {
      //   isErrorAmount = true;
      //   errorToDisplay = AppLocalizations.of(NavigationService.navigatorKey.currentContext!)!.withdrawInfo5;
      //   notifyListeners();
      //   return false;
      // }
    }
    notifyListeners();
    return true;
  }

  void changeFocus(bool isUnit, BuildContext context) {
    if (isUnit) {
      isAmountFocusedForUI = false;
      isUnitFocusedForUI = true;
      //FocusScope.of(context).requestFocus(unitFocusNode);
      color1 = setColor(light: lightInActiveColor, dark: darkInActiveColor);
      color2 = setColor(light: lightTextColor, dark: darkTitleColor);
    } else {
      isAmountFocusedForUI = true;
      isUnitFocusedForUI = false;
      //FocusScope.of(context).requestFocus(amountFocusNode);
      color1 = setColor(light: lightTextColor, dark: darkTitleColor);
      color2 = setColor(light: lightInActiveColor, dark: darkInActiveColor);
    }
    notifyListeners();
  }

  FundDetailResponse fundDetailResponse = FundDetailResponse();

  FundDetailResponse get getFundDetailResponse => fundDetailResponse;

  set setFundDetailResponse(FundDetailResponse val) {
    fundDetailResponse = val;
    if (val.status == true) {
      if (getFundDetailResponse.data != null && getFundDetailResponse.data?.fundSchemeData?.length != 0) {
        FundSchemeData dataFund = getFundDetailResponse.data!.fundSchemeData!.first;
        minWithdrawalAmount = double.parse(dataFund.minWithdrawalAmount!.toString());
        withdrawalMultiples = double.parse(dataFund.withdrawalMultiples!.toString());
        maxWithdrawalAmount = double.parse(dataFund.maxWithdrawalAmount!.toString());
        minWithdrawalUnits = double.parse(dataFund.minWithdrawalUnits!.toString());
        maxWithdrawalUnits = double.parse(dataFund.maxWithdrawalUnits!.toString());
      } else {
        commonSnackBar(
            AppLocalizations.of(NavigationService.navigatorKey.currentContext!)!.no_data_available);
        CustomNavigation.pop();
      }
    } else {
      commonSnackBar(val.message!);
    }
    notifyListeners();
  }

  void getFundDetailsInitials(String appreciateId) async {
    try {
      FundDetailResponse response = await withdrawMoneySC.getFundDetailsSC(appreciateId);
      if (response.status == true) {
        fundDetailResponse = response;
        setFundDetailResponse = response;
      } else {
        commonSnackBar(response.message!);
        setFundDetailResponse = FundDetailResponse(status: false, message: response.message!);
        fundDetailResponse = FundDetailResponse(status: false, message: response.message!);
      }
    } catch (e) {
      debugPrint('-->${e.toString()}');
      if (e is DioException) {
        setFundDetailResponse =
            FundDetailResponse(status: false, message: e.response?.data?['message'] ?? somethingWentWrong);
        fundDetailResponse =
            FundDetailResponse(status: false, message: e.response?.data?['message'] ?? somethingWentWrong);
        commonSnackBar(e.response?.data?['message'] ?? somethingWentWrong);
      }
    }
    notifyListeners();
  }

  createOTPWithDraw(
      mfId, String? amount, String? unit, bool isFullWithdraw, bool isAmountConverted, bool isUnit) async {
    if (amount!.contains("\u20B9")) {
      amount = amount.replaceAll("\u20B9", "");
      amount = amount.replaceAll(",", "");
    }
    try {
      final payload = {
        "product": "mutual_fund",
        "mf_id": mfId,
        "order_type": "mf_redemption",
        "amount": double.parse(amount),
        "units": double.parse(unit!),
        "use_quantity": isUnit == true ? true : false,
        "withdrawal_type": isFullWithdraw ? "full_withdrawal" : "partial_withdrawal",
        "retry": false,
        "step": "create_otp",
      };

      WithDrawOtpResponseModel response = await withdrawMoneySC.checkWithdrawSC(payload);
      if (response.status == true) {
        CustomNavigation.push(ConfirmOTPPage(
          index: 0,
          requestId: response.data!.requestId!,
          orderId: response.data!.orderId!,
          mobileNo: response.data!.mobileNumber!,
          pageEnum: OTPPageEnum.withDraw,
          isFullWithdraw: isFullWithdraw,
          isAmountConverted: isAmountConverted,
          amount: amount,
          unit: unit,
        ));
      } else {
        commonSnackBar(response.message!);
      }
    } catch (e) {
      closeLoader();
      if (e is DioException) {
        commonSnackBar(e.response?.data?['message'] ?? somethingWentWrong);
      }
    }
  }

  bool isAmountValid(double amount, double withdrawalMultiples) {
    print("==========isAmountValid");
    print(amount);
    print(withdrawalMultiples);
    print(amount % withdrawalMultiples);

    return amount % withdrawalMultiples == 0;
  }

  String getTitleText() {
    if (isAmountFocusedForUI) {
      return enterAmount;
    } else if (isUnitFocusedForUI) {
      return enterUnit;
    } else {
      return enterWithdraw;
    }
  }

  void changeFocusImg() {
    if (isAmountFocusedForUI) {
      isAmountFocusedForUI = false;
      isUnitFocusedForUI = true;
      FocusScope.of(NavigationService.navigatorKey.currentContext!).requestFocus(unitFocusNode);
      color1 = setColor(light: lightInActiveColor, dark: darkInActiveColor);
      color2 = setColor(light: lightTextColor, dark: darkTitleColor);
    } else {
      isAmountFocusedForUI = true;
      isUnitFocusedForUI = false;
      FocusScope.of(NavigationService.navigatorKey.currentContext!).requestFocus(amountFocusNode);
      color1 = setColor(light: lightTextColor, dark: darkTitleColor);
      color2 = setColor(light: lightInActiveColor, dark: darkInActiveColor);
    }
    notifyListeners();
  }
}
