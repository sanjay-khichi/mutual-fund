import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/model/all_transaction_list_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/portfolio_oneday_daily_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/service/portfolio_detail_service.dart';
import 'package:mf_flutter/presentation/screens/portfolio/service/portfolio_service.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/widgets/lockin_period_bottomsheet.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/withdraw_detail_resp.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/view/withdrawal_page.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class PortfolioDetailVM extends ChangeNotifier {
  AllTransactionListResponse buyOrderListResponse = AllTransactionListResponse();
  AllTransactionListResponse withdrawalOrderListResponse = AllTransactionListResponse();
  AllTransactionListResponse orderListData = AllTransactionListResponse();
  PortfolioDetailSC portfolioDetailSC = PortfolioDetailSC();
  bool _isLoading = false;
  PortfolioOneDayDailyResponse portfolioTotalDailyPLResponse = PortfolioOneDayDailyResponse();
  PortfolioSC portfolioSC = PortfolioSC();

  AllTransactionListResponse investmentAllTransactionListResponse =AllTransactionListResponse();
  AllTransactionListResponse withdrawalAllTransactionListResponse = AllTransactionListResponse();
  bool investmentAllTransactionLoader = false;
  bool withdrawalAllTransactionLoader = false;

  bool get isLoading => _isLoading;
  bool _isLoadingTransaction = false;

  bool get isLoadingTransaction => _isLoadingTransaction;

  int _currentIndexForPL = 0;

  int get getcurrentIndexForPL => _currentIndexForPL;

  List<String> orderStatusId = [];
  DateTime? fromDate;
  DateTime? toDate;

  final List<String> _selectedFilter = [];
  List<String> get getSelectedFilter => _selectedFilter;
  set setSelectedFilter(String val){
    print(val);
    if(getSelectedFilter.contains(val)){
      _selectedFilter.remove(val);
    }else{
      _selectedFilter.add(val);
    }
    if(_selectedFilter.isEmpty){
      _isShowFilter = false;
    }
    print(getSelectedFilter.length);
    notifyListeners();
  }
  bool _isShowFilter = false;
  bool get getIsShowFilter =>_isShowFilter;

  int _singleSelectionFilter = 0;
  int get getSingleSelectionFilter => _singleSelectionFilter;
  set setSingleSelectionFilter(int val){
    _singleSelectionFilter = val;
    notifyListeners();
  }
  set setInitialIsShowFilter(bool val){
    _isShowFilter = val;
   // notifyListeners();
  }set setIsShowFilter(bool val){
    _isShowFilter = val;
    notifyListeners();
  }
  void clearSelectedFilter(){
    _singleSelectionFilter = 0;
    _selectedFilter.clear();
    //notifyListeners();
  }

  void init(String fundId) {
    getOrderListData(type: 'buy',fundId: fundId);
    getOrderListData(type: 'sell',fundId: fundId);
  }

  Future<void> getOrderListData({required String type,fundId}) async {
    print("===========getOrderListData========");
    print(fundId);
    final requestData = {
      "product": ["mutual_fund"],
      "timezone": "Asia/Kolkata",
      "filters": {
       "mf_id": [fundId],
        "transaction_type": [type]
      },
      "record_orientation": "flat",
      "page": 1,
      "page_size": 4
    };

    _isLoadingTransaction = true;
    try {
      AllTransactionListResponse response =
          await portfolioDetailSC.getOrderListDataApi(requestData: requestData);
      if (response.status == true) {
        if (type == 'buy') {
          buyOrderListResponse = response;
          orderListData = response;
          notifyListeners();
        } else {
          withdrawalOrderListResponse = response;
        }
        _isLoadingTransaction = false;
      } else {
        _isLoadingTransaction = false;
      }
    } on Exception {
      orderListData = AllTransactionListResponse();
      _isLoading = false;
    }
    notifyListeners();
  }

  int _currentIndex = 0;

  int get getCurrentIndex => _currentIndex;

  // int _sipTabCurrentIndex = 0;

  // int get sipTabCurrentIndex => _sipTabCurrentIndex;

  // String? _value = "";

  // String? get getValue => _value;

  set setCurrentIndex(int val) {
    _currentIndex = val;
    notifyListeners();
  }

  WithdrawDetail withdrawDetail = WithdrawDetail();
  // set setSipTabCurrentIndex(int val) {
  //   _sipTabCurrentIndex = val;
  //   notifyListeners();
  // }

  Future<void> getPortfolioData({required String mfId}) async {
    _isLoading = true;
    try {
      PortfolioOneDayDailyResponse response = await portfolioSC.getPortfolioApi(mfId: mfId);
      if (response.status == true) {
        _isLoading = false;
        portfolioTotalDailyPLResponse = response;
      } else {
        _isLoading = false;
      }
    } on Exception {
      portfolioTotalDailyPLResponse = PortfolioOneDayDailyResponse();
      _isLoading = false;
    }
    notifyListeners();
  }

  void updateTabValue(int position) {
    _currentIndexForPL = position;
    notifyListeners();
  }

  Future getAllTransactionHistoryInvestmentData(int i,String fundId,List<String> val) async {
    investmentAllTransactionListResponse = AllTransactionListResponse();
    final requestData = {
      "product": ["mutual_fund"],
      "timezone": "Asia/Kolkata",
      "filters": {
        "mf_id": [fundId],
        "transaction_type": ['buy'],
        "order_status": val,
        "date": {"from": fromDate?.toUtc().toIso8601String(), "to": toDate?.toUtc().toIso8601String()},
      },
      "record_orientation": "flat",
      "page": 1,
      "page_size": 10
    };
    investmentAllTransactionLoader = true;

    try {
      AllTransactionListResponse response =
          await portfolioDetailSC.getOrderListDataApi(requestData: requestData);
      if (response.status == true) {
        investmentAllTransactionListResponse = response;
        investmentAllTransactionLoader = false;
        notifyListeners();
      } else {
        investmentAllTransactionLoader = false;
      }
    } on Exception {
      investmentAllTransactionLoader = false;
      investmentAllTransactionListResponse = AllTransactionListResponse();
    }
    notifyListeners();
  }

  Future getAllTransactionHistoryWithdrawalData(int i,String fundId,List<String> val) async {
    withdrawalAllTransactionListResponse = AllTransactionListResponse();
    final requestData = {
      "product": ["mutual_fund"],
      "timezone": "Asia/Kolkata",
      "filters": {
        "mf_id": [fundId],
        "transaction_type": ['sell'],
        "order_status": val,
        "date": {"from": fromDate?.toUtc().toIso8601String(), "to": toDate?.toUtc().toIso8601String()},
      },
      "record_orientation": "flat",
      "page": i,
      "page_size": 10
    };
    withdrawalAllTransactionLoader = true;
    try {
      AllTransactionListResponse response =
          await portfolioDetailSC.getOrderListDataApi(requestData: requestData);
      if (response.status == true) {
        withdrawalAllTransactionLoader = false;
        withdrawalAllTransactionListResponse = response;
        notifyListeners();
      } else {
        withdrawalAllTransactionLoader = false;
      }
    } on Exception {
      withdrawalAllTransactionLoader = false;
    }
    notifyListeners();
  }

  Future nextPageInvestment(String fundId) async {
    if(investmentAllTransactionListResponse.data?.nextPagingKey!=null){
      int pageNo = 1;
      final requestData = {
        "product": ["mutual_fund"],
        "timezone": "Asia/Kolkata",
        "filters": {
          "mf_id": [fundId],
          "transaction_type": ['buy'],
          "order_status": orderStatusId,
          "date": {"from": fromDate?.toUtc().toIso8601String(), "to": toDate?.toUtc().toIso8601String()},
        },
        "record_orientation": "flat",
        "page": pageNo,
        "page_size": 10,
        "next_paging_key": {"offset": investmentAllTransactionListResponse.data?.nextPagingKey==null?0:investmentAllTransactionListResponse.data?.nextPagingKey["offset"]},
      };
      if (investmentAllTransactionListResponse.data?.orderList != null) {
        pageNo = investmentAllTransactionListResponse.data!.orderList!.length + 1;
      }
      AllTransactionListResponse response =
      await portfolioDetailSC.getOrderListDataApi(requestData: requestData);
      if (response.status == true) {
        investmentAllTransactionListResponse.type = response.type;
        investmentAllTransactionListResponse.message = response.message;
        investmentAllTransactionListResponse.status = response.status;
        investmentAllTransactionListResponse.errorStatus = response.errorStatus;
        investmentAllTransactionListResponse.data?.nextPagingKey = response.data?.nextPagingKey;
        investmentAllTransactionListResponse.data?.pageCount = response.data?.pageCount;
        investmentAllTransactionListResponse.data?.totalRecords = response.data?.totalRecords;
        response.data?.orderList?.forEach((element) {
          investmentAllTransactionListResponse.data?.orderList?.add(element);
        });
        notifyListeners();
      }

      else {
        notifyListeners();
      }
    }

  }

  Future nextPageWithdrawal(String fundId) async {
    if(withdrawalAllTransactionListResponse.data?.nextPagingKey!=null){
      int pageNo = 1;
      final requestData = {
        "product": ["mutual_fund"],
        "timezone": "Asia/Kolkata",
        "filters": {
          "mf_id": [fundId],
          "transaction_type": ['sell'],
          "order_status": orderStatusId,
          "date": {"from": fromDate?.toUtc().toIso8601String(), "to": toDate?.toUtc().toIso8601String()},
        },
        "record_orientation": "flat",
        "page": pageNo,
        "page_size": 10,
        "next_paging_key": {"offset": withdrawalAllTransactionListResponse.data?.nextPagingKey==null?0:withdrawalAllTransactionListResponse.data?.nextPagingKey["offset"]},
      };
      if (withdrawalAllTransactionListResponse.data?.orderList != null) {
        pageNo = withdrawalAllTransactionListResponse.data!.orderList!.length + 1;
      }
      AllTransactionListResponse response = await portfolioDetailSC.getOrderListDataApi(requestData: requestData);
      if (response.status == true) {
        withdrawalAllTransactionListResponse.type = response.type;
        withdrawalAllTransactionListResponse.message = response.message;
        withdrawalAllTransactionListResponse.status = response.status;
        withdrawalAllTransactionListResponse.errorStatus = response.errorStatus;
        withdrawalAllTransactionListResponse.data?.nextPagingKey = response.data?.nextPagingKey;
        withdrawalAllTransactionListResponse.data?.pageCount = response.data?.pageCount;
        withdrawalAllTransactionListResponse.data?.totalRecords = response.data?.totalRecords;
        response.data?.orderList?.forEach((element) {
          withdrawalAllTransactionListResponse.data?.orderList?.add(element);
        });
        notifyListeners();
      }
      else {
        notifyListeners();
      }
    }

  }

  void updateTransactionHistoryIndex(int position) {
    setCurrentIndex = position;
    if (position == 0) {
      orderListData = buyOrderListResponse;
    } else {
      orderListData = withdrawalOrderListResponse;
    }
    notifyListeners();
  }

  Future<WithdrawDetail> getWithdrawDetails(String appreciateId) async {
    try {
      WithdrawDetail response = await portfolioDetailSC.getWithdrawDetailsSC(appreciateId);
      if (response.status == true) {
        withdrawDetail = response;
        print("withdrawDetail1${withdrawDetail.status}");
        notifyListeners();
        return response;
      } else {
        commonSnackBar(response.message!);
        withdrawDetail = WithdrawDetail(status: false,message: response.message!);
        return WithdrawDetail(status: false);
      }
    } catch (e) {
      if (e is DioException) {
        commonSnackBar(e.response?.data?['message'] ?? somethingWentWrong);
        withdrawDetail = WithdrawDetail(status: false, message: e.response?.data?['message'] ?? somethingWentWrong);
        return WithdrawDetail(status: false, message: e.response?.data?['message'] ?? somethingWentWrong);
      }
      withdrawDetail = WithdrawDetail(status: false,message: somethingWentWrong);
      return WithdrawDetail(status: false);
    }
  }

  void manageClick(BuildContext context, String id, value,String mfId) {
    print("withdrawDetail2${withdrawDetail.data?.withdrawalDetails?.lockInPeriod}");
    print("-------${withdrawDetail.data?.withdrawalDetails?.lockInPeriod?.servingLockIn}");
    print(withdrawDetail.data?.withdrawalDetails);
    print("-------");
    print(withdrawDetail.status);
    if (withdrawDetail.status == true) {
      print('12');
      if (withdrawDetail.data?.withdrawalDetails?.lockInPeriod?.servingLockIn ?? true) {
        print('1');
        if (withdrawDetail.data!.withdrawalDetails!.lockInPeriod!.isElss! !=true) {
          print('2');
          lockInPeriodBottomSheet(
              context, "", withdrawDetail.data?.withdrawalDetails?.lockInPeriod?.timePeriod ?? "");
        } else {
          print('3');
          lockInPeriodBottomSheet(context, "elss", withdrawDetail.data?.withdrawalDetails?.lockInPeriod?.timePeriod ?? "");
        }
        print('4');
      }
      else {
        print('5');
        print(withdrawDetail.data?.withdrawalDetails?.exitLoad);
        print(value.portfolioTotalDailyPLResponse.data);
        if (value.portfolioTotalDailyPLResponse.data != null ) {
          print(portfolioTotalDailyPLResponse.data!.currentNav);
          print(portfolioTotalDailyPLResponse.data!.currentValue);
          print(portfolioTotalDailyPLResponse.data!.totalUnits);
          CustomNavigation.push(WithdrawalPage(
              mfId: mfId,
              invested: portfolioTotalDailyPLResponse.data!.investedAmount != null
                  ? "${portfolioTotalDailyPLResponse.data!.investedAmount.toStringAsFixed(2)}"
                  : "₹-",
              current: portfolioTotalDailyPLResponse.data!.currentValue != null
                  ? "${portfolioTotalDailyPLResponse.data!.currentValue!.toStringAsFixed(2)}"
                  : "=",
              currentNav: portfolioTotalDailyPLResponse.data!.currentNav ?? 0,
              appreciateId: id,
              withdrawDetailResponse: withdrawDetail,
            units: portfolioTotalDailyPLResponse.data!.totalUnits.toStringAsFixed(2) ?? 0
          ));
        }
        else {
          print("object");
          commonSnackBar(AppLocalizations.of(context)!.no_data_available);
        }
      }
    }
    else {
      commonSnackBar(somethingWentWrong);
    }
  }

  void enableServingLockInElss(){
    withdrawDetail.data?.withdrawalDetails?.lockInPeriod?.servingLockIn = true;
    withdrawDetail.data?.withdrawalDetails?.lockInPeriod?.isElss = true;
    print("servingLockIn:${withdrawDetail.data?.withdrawalDetails?.lockInPeriod?.servingLockIn}");
    print("isElss:${withdrawDetail.data?.withdrawalDetails?.lockInPeriod?.isElss}");
  }
  void enableServingLockIn(){
    withdrawDetail.data?.withdrawalDetails?.lockInPeriod?.servingLockIn = true;
    withdrawDetail.data!.withdrawalDetails?.lockInPeriod!.isElss = false;
  }
  void enableWithdraw(){
    withdrawDetail.data?.withdrawalDetails?.lockInPeriod?.servingLockIn = true;
    withdrawDetail.data!.withdrawalDetails?.lockInPeriod!.isElss = false;
  }


}

class FilterData {
  String? category;
  int? index;
  List<OrderFilterItems>? categoryItems;

  FilterData({this.category, this.categoryItems, this.index});
}

class OrderFilterItems {
  final String title;
  final List<String> value;
  final bool isCustomDate;
  final bool isMultiSelect;
  final DateTime? fromDate;
  final DateTime? toDate;

  OrderFilterItems(
      {required this.title,
      required this.value,
      required this.isCustomDate,
      required this.isMultiSelect,
      this.fromDate,
      this.toDate});
}
