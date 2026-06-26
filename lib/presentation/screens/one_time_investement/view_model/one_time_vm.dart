import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/presentation/common/error_model.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view/screens/confirm_otp_page.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';

import '../../../utils/navigation.dart';
import '../../../utils/utils.dart';
import '../model/fund_detail_response.dart';
import '../model/one_time_req_model.dart';
import '../model/one_time_response.dart';
import '../model/quic_fund_detail_model.dart';
import '../model/year_wise_return_model.dart';
import '../service/one_time_sc.dart';
import '../views/screens/one_time_investment_page.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OneTimeVM extends ChangeNotifier {
  QuickFundDetailModel model = QuickFundDetailModel();

  bool isFirstInvestment = true;
  OneTimeSC oneTimeCheckOutSC = OneTimeSC();
  YearWiseReturnModel yearWiseReturnList = YearWiseReturnModel();
  FundDetailResponse fundDetailResponse = FundDetailResponse();

  FundDetailResponse get getFundDetailResponse => fundDetailResponse;
  int minValueToCompare = 0;
  int maxValueToCompare = 0;

  List<String> keysListYear = ["1Y Return", "3Y Return", "5Y Return", "10Y Return"];
  List<String> valuesListYearReturnVal = [];

  set setYearReturnList(YearWiseReturnModel val) {
    yearWiseReturnList = val;
    valuesListYearReturnVal.add('${(yearWiseReturnList.data?.y1Return ?? "").toString()}%');
    valuesListYearReturnVal.add('${(yearWiseReturnList.data?.y3Return ?? "").toString()}%');
    valuesListYearReturnVal.add('${(yearWiseReturnList.data?.y5Return ?? "").toString()}%');
    valuesListYearReturnVal.add('${(yearWiseReturnList.data?.y10Return ?? "").toString()}%');
    notifyListeners();
  }

  set setFundDetailResponse(FundDetailResponse val) {
    fundDetailResponse = val;
    if (getFundDetailResponse.data?.fundSchemeData != null &&
        getFundDetailResponse.data!.fundSchemeData!.isNotEmpty) {
      FundSchemeData dataFund = getFundDetailResponse.data!.fundSchemeData!.first;
      minValueToCompare =
          isFirstInvestment ? dataFund.minInitialInvestment! : dataFund.minAdditionalInvestment!;
      maxValueToCompare =
          isFirstInvestment ? dataFund.maxInitialInvestment! : dataFund.maxAdditionalInvestment!;
      notifyListeners();
    }
  }

  bool isError = false;
  bool isChecked = false;
  bool isOpen = false;
  TextEditingController textEditingController = TextEditingController();

  void onetimeCheckout(
      String appreciateId, OverviewData data, bool isRetry, String step, int amount, String from, String mfId) async {
    OneTimeReqModel oneTimeReqModel = OneTimeReqModel();
    oneTimeReqModel.product = "mutual_fund";
    oneTimeReqModel.transactionType = "buy";
    oneTimeReqModel.orderType = "mf_purchase";
    oneTimeReqModel.paymentType = "one_time_payment";
    oneTimeReqModel.step = step;
    oneTimeReqModel.schemeId = appreciateId;
    oneTimeReqModel.amount = amount;
    oneTimeReqModel.mfId = mfId;
    oneTimeReqModel.nav = data.fundDetails?.first.navRupees?.value;
    oneTimeReqModel.navDate = data.fundDetails?.first.navDate?.value;
    oneTimeReqModel.retry = isRetry;

    try {
      OneTimeResponseModel response = await oneTimeCheckOutSC.checkOutOneTimeSC(oneTimeReqModel.toJson());
      if (response.status == true) {
        CustomNavigation.push(ConfirmOTPPage(
          index: 0,
          orderId: response.data?.orderId,
          requestId: response.data?.requestId,
          oneTimeReqModel: oneTimeReqModel,
          mobileNo: response.data?.mobileNumber,
          pageEnum: OTPPageEnum.oneTimeDirect,
        ));
      } else {
        commonSnackBar(response.message!);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future getYearWiseReturn(companyId, companyIdType) async {
    try {
      YearWiseReturnModel response = await oneTimeCheckOutSC.yearWiseReturnSC(companyId, companyIdType);
      if (response.status == true) {
        setYearReturnList = response;
      }
    } on Exception {
      setYearReturnList = YearWiseReturnModel();
    }
  }

  Future<FundDetailResponse> getFundDetailsForMinMax(String appreciateId) async {
    print('w');
    try {
      FundDetailResponse response = await oneTimeCheckOutSC.getFundDetailsSC(appreciateId);
      if (response.status == true) {
        fundDetailResponse = response;
        setFundDetailResponse = response;
        notifyListeners();
        return response;
      } else {
        fundDetailResponse = FundDetailResponse(status: false, message: response.message);
        notifyListeners();
        return fundDetailResponse;
      }
    } catch (e) {
      String errorMessage = "Unknown error";
      if (e is DioException) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
        debugPrint('e.response ${e.response}');
      }
      fundDetailResponse = FundDetailResponse(status: false, message: errorMessage);
      notifyListeners();
      return fundDetailResponse;
    }
  }

  void setQuickFundDetail(OverviewData data, String risk, String type, String category) {
    data.fundDetails?.forEach((element) {
      print("=================data.fundDetails====");
      print(element.toJson());
    });
    double minAmount = data.fundDetails!.first.minLumpsum!.value!;
    int minAmountInt = minAmount.toInt();

    model = QuickFundDetailModel(
        fundSize: '${data.fundDetails?.first.fundSize!.value.toString()} Cr',
        expenseRatio: '${data.fundDetails?.first.expenseRatio!.value.toString()}%',
        minInvestment: '₹${minAmountInt.toString()}',
        minSIPAmt: '₹${data.fundDetails?.first.minSipamount!.value.toString()}',
        navDate: data.fundDetails?.first.navDate!.value.toString(),
        risk: risk,
        type: type,
        category: category,
        val:
            "₹${data.fundDetails?.first.navRupees!.value.toString()} (${data.fundDetails?.first.navPercent!.value!.toStringAsPrecision(3)}%)",
        keysListYear: keysListYear,
        valuesListYearReturnVal: valuesListYearReturnVal);
    notifyListeners();
  }

  ErrorModel isValidation(BuildContext context) {
    String data = textEditingController.text.replaceAll(',', '');
    if (isError == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(data)) {
      return ErrorModel(isError: true, message: AppLocalizations.of(context)!.enter_a_valid_investment_amount );
    } else if (int.parse(data) < minValueToCompare) {
      return ErrorModel(isError: true, message: "${AppLocalizations.of(context)!.minimum_investment_amount_is} ₹$minValueToCompare");
    } else if (int.parse(data) > maxValueToCompare) {
      return ErrorModel(isError: true, message: "${AppLocalizations.of(context)!.minimum_investment_amount_is} ₹$maxValueToCompare");
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }


  void checkValidation(String appreciateId, OverviewData data, String mfId) {
    onetimeCheckout(appreciateId, data, false, "create_otp",
        int.parse(textEditingController.text.replaceAll(',', '')), 'oneTime',mfId);
  }

  void validateSIP(String appreciateId, OverviewData data) {
    OneTimeReqModel oneTimeReqModel = OneTimeReqModel();
    CustomNavigation.push(ConfirmOTPPage(
      index: 2,
      orderId: '',
      requestId: '',
      oneTimeReqModel: oneTimeReqModel,
      mobileNo: '',
      pageEnum: OTPPageEnum.sip,
    ));
    // onetimeCheckout(appreciateId, data, false, "create_otp",
    //     int.parse(textEditingController.text.replaceAll(',', '')), 'oneTime');
  }
}
