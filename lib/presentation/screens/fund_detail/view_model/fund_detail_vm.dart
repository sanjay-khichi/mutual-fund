import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_data_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/get_activity_data_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/service/fund_detail_service.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_graph_response.dart';

import '../../../../mixpanel.dart';

class FundDetailVM extends ChangeNotifier {
  FundDetailSC fundDetailSC = FundDetailSC();
  FundDetailGraphResponse fundDetailGraphResponse = FundDetailGraphResponse();
  GetActivityDataResponse getActivityDataResponse = GetActivityDataResponse();
  FundDetailOverviewModel fundDetailOverviewModel = FundDetailOverviewModel();

  FundDetailOverviewModel get getFundDetailOverviewModel => fundDetailOverviewModel;
  FundDataResponse fundDataResponse = FundDataResponse();
  int selectedTabIndex = 0;
  bool isLoading = false;
  late TabController tabController;

  List<Map<String, dynamic>> timeLineData = [
    {'title': '1 W', 'isEnabled': true, 'periodValue': '1', 'period': 'W'},
    {'title': '1 M', 'isEnabled': false, 'periodValue': '1', 'period': 'M'},
    {'title': '3 M', 'isEnabled': false, 'periodValue': '3', 'period': 'M'},
    {'title': '1 Y', 'isEnabled': false, 'periodValue': '1', 'period': 'Y'},
    {'title': '5 Y', 'isEnabled': false, 'periodValue': '5', 'period': 'Y'},
    {'title': 'ALL', 'isEnabled': false, 'periodValue': 'all', 'period': 'Y'}
  ];

  void setTabIndex(int index) {
    selectedTabIndex = index;
    notifyListeners();
  }

  Future<void> getFundGraphData(
      {required String period,
      required String periodVal,
      required String appreciateId,
      required String companyIdType}) async {
    isLoading = true;
    try {
      FundDetailGraphResponse response = await fundDetailSC.fundDetailGraphApi(
          period: period, periodVal: periodVal, appreciateId: appreciateId, companyIdType: companyIdType);
      if (response.status == true) {
        isLoading = false;
        fundDetailGraphResponse = response;
        notifyListeners();
      } else {
        isLoading = false;
        notifyListeners();
      }
    } on Exception {
      isLoading = false;
      fundDetailGraphResponse = FundDetailGraphResponse();
      notifyListeners();
    }
    notifyListeners();
  }

  void updateTimeLine(int index) {
    for (int i = 0; i < timeLineData.length; i++) {
      if (i == index) {
        timeLineData[i]['isEnabled'] = true;
      } else {
        timeLineData[i]['isEnabled'] = false; // Disable other items
      }
    }
    notifyListeners();
  }

  Future<GetActivityDataResponse> getActivityData({required String appreciateId}) async {
    try {
      GetActivityDataResponse response = await fundDetailSC.getActivityDataApi(appreciateId: appreciateId);
      if (response.status == true) {
        getActivityDataResponse = response;
      } else {
        getActivityDataResponse = GetActivityDataResponse();
      }
    } catch (e) {
      debugPrint('error - $e');
      getActivityDataResponse = GetActivityDataResponse();
    }
    notifyListeners();
    return getActivityDataResponse;
  }

  Future<FundDetailOverviewModel> fetchFundDetailOverviewData(
      {required String appreciateId, required String companyType}) async {
    try {
      FundDetailOverviewModel response =
          await fundDetailSC.fundDetailOverviewApi(appreciateId: appreciateId, companyType: companyType);
      if (response.status == true) {
        fundDetailOverviewModel = response;
      } else {
        final elseResponse = FundDetailOverviewModel(status: false);
        fundDetailOverviewModel = elseResponse;
      }
    } catch (e) {
      final response = FundDetailOverviewModel(status: false, message: e.toString());
      fundDetailOverviewModel = response;
    }
    notifyListeners();
    return fundDetailOverviewModel;
  }

  Future<void> getFundData({required String appreciateId, required String companyType}) async {
    try {
      debugPrint('enter in fund data');
      FundDataResponse response =
          await fundDetailSC.fundDataApi(appreciateId: appreciateId, companyType: companyType);
      debugPrint('enter in - $response');
      if (response.status == true) {
        fundDataResponse = response;
        sendMixPanelEvent(fundDataResponse.data?.schemeName ?? '');
      }
    } catch (e) {
      debugPrint('enter in catch - $e');
      FundDataResponse response = FundDataResponse(status: false, message: e.toString());
      fundDataResponse = response;
    }
    notifyListeners();
  }

  void sendMixPanelEvent(String fund) {
    if (fund == '') {
      return;
    }
    print('fund: $fund');
    MixPanel.mixpanelTrack('Capture Fund detail', true, 'Fund detail screen', extraData: {'fund': fund});
  }
}
