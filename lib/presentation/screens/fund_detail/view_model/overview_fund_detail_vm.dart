import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/service/fund_detail_overview_service.dart';

class OverViewFundDetailVM extends ChangeNotifier {
  FundDetailOverViewSC fundDetailOverViewSC = FundDetailOverViewSC();
  FundDetailOverviewModel fundDetailOverviewModel = FundDetailOverviewModel();
  bool _disposed = false;
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  FundDetailOverviewModel get getFundDetailOverviewData => fundDetailOverviewModel;

 /* set setFundDetailOverviewData(FundDetailOverviewModel val) {
    fundDetailOverviewModel = val;
    notifyListeners();
  }*/

  bool _isExpandableFundDetail = true;

  bool get isExpandableFundDetail => _isExpandableFundDetail;

  bool _isExpandableDividends = true;

  bool get isExpandableDividends => _isExpandableDividends;

  bool _isExpandableFundManager = true;

  bool get isExpandableFundManager => _isExpandableFundManager;

  bool _isExpandableFundHouseInvestment = true;

  bool get isExpandableFundHouseInvestment => _isExpandableFundHouseInvestment;

  void updateFundDetailExpandable() {
    _isExpandableFundDetail = !_isExpandableFundDetail;
    notifyListeners();
  }

  void updateDividendExpandable() {
    _isExpandableDividends = !_isExpandableDividends;
    notifyListeners();
  }

  void updateFundManagerExpandable() {
    _isExpandableFundManager = !_isExpandableFundManager;
    notifyListeners();
  }

  void updateFundHouseInvestmentExpandable() {
    _isExpandableFundHouseInvestment = !_isExpandableFundHouseInvestment;
    notifyListeners();
  }

  Future<void> fetchFundDetailOverviewData(
      {required String appreciateId, required String companyType}) async {
    _isLoading = true;
    try {
      FundDetailOverviewModel response = await fundDetailOverViewSC.fundDetailOverviewApi(
          appreciateId: appreciateId, companyType: companyType);
      if (response.status == true) {
        _isLoading = false;
       // setFundDetailOverviewData = response;
      } else {
        _isLoading = false;
      }
    } on Exception {
      //setFundDetailOverviewData = FundDetailOverviewModel();
      _isLoading = false;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (!_disposed) {
      super.notifyListeners();
    }
  }

  String formatPercent(dynamic value) {
    if (value != null && value is num) {
      return value.toStringAsFixed(2);
    } else {
      return "-";
    }
  }
}
