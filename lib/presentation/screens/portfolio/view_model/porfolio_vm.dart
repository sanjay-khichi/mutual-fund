import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/portfolio_my_mutual_fund_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/portfolio_oneday_daily_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/service/portfolio_service.dart';

class PortfolioProvider extends ChangeNotifier {
  PortfolioSC portfolioSC = PortfolioSC();
  int _currentIndex = 0;
  int pageNo = 1;
  List<MutualFundList> mutualFundList = [];

  int get currentIndex => _currentIndex;
  PortfolioOneDayDailyResponse portfolioTotalDailyPLResponse = PortfolioOneDayDailyResponse();
  PortfolioMyMutualFundResponse portfolioMyMutualFundResponse = PortfolioMyMutualFundResponse();

  PortfolioMyMutualFundResponse get listOfMyMutualFundResponse => portfolioMyMutualFundResponse;

  set setNextMyMutualFundList(PortfolioMyMutualFundResponse val) {
    if (val.data != null) {
      for (var element in val.data!.mutualFundList!) {
        portfolioMyMutualFundResponse.data!.mutualFundList!.add(element);
      }
    }
    notifyListeners();
  }

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  bool _isLoadingMyMutualFund = false;

  bool get isLoadingMyMutualFund => _isLoadingMyMutualFund;

  Future<void> getMyMutualFundData({required int nextPage}) async {
    _isLoadingMyMutualFund = true;
    try {
      PortfolioMyMutualFundResponse response = await portfolioSC.getMyMutualFundDataApi(page: nextPage);
      if (response.status == true) {
        _isLoadingMyMutualFund = false;
        print("========response");
        print(response.data);
        portfolioMyMutualFundResponse = response;
      } else {
        _isLoadingMyMutualFund = false;
      }
    } on Exception {
      portfolioMyMutualFundResponse = PortfolioMyMutualFundResponse();
      _isLoadingMyMutualFund = false;
    }
    notifyListeners();
  }

  Future<void> getPortfolioData({String? mfId}) async {
    _isLoading = true;
    portfolioTotalDailyPLResponse = PortfolioOneDayDailyResponse();
    try {
      PortfolioOneDayDailyResponse response = await portfolioSC.getPortfolioApi(mfId: mfId ?? '');
      if (response.status == true) {
        _isLoading = false;
        portfolioTotalDailyPLResponse = response;
      } else {
        _isLoading = false;
        var response = PortfolioOneDayDailyResponse(status: false, message: 'something wents wrong');
        portfolioTotalDailyPLResponse = response;
      }
    } catch (e) {
      var response = PortfolioOneDayDailyResponse(status: false, message: e.toString());
      portfolioTotalDailyPLResponse = response;
      _isLoading = false;
    }
    debugPrint(
        'portfolioTotalDailyPLResponse ---- ${portfolioTotalDailyPLResponse.data?.currentNav.toString()}');
    notifyListeners();
  }

  void updateTabValue(int position) {
    _currentIndex = position;
    notifyListeners();
  }

  Future nextPage() async {
    int pageNo = 1;

    // Check if the existing list is not null and not empty
    if (portfolioMyMutualFundResponse.data?.mutualFundList != null &&
        portfolioMyMutualFundResponse.data!.mutualFundList!.isNotEmpty) {
      // Calculate the next page based on the current list size
      pageNo = (portfolioMyMutualFundResponse.data!.mutualFundList!.length ~/ 10) + 1;
    }

    PortfolioMyMutualFundResponse response = await portfolioSC.getMyMutualFundDataApi(page: pageNo);

    if (response.status == true) {
      setNextMyMutualFundList = response;
    }
  }

  Future<void> getPortfolioMutualFundData() async {
    try {
      PortfolioMyMutualFundResponse response = await portfolioSC.getMyMutualFundDataApi(page: pageNo);
      if (response.status == true) {
        portfolioMyMutualFundResponse = response;
        mutualFundList.addAll(response.data!.mutualFundList!);
        notifyListeners();
        pageNo++;
      }
    } catch (e) {
      print("===============e");
      print(e);
      portfolioMyMutualFundResponse = PortfolioMyMutualFundResponse(status: false, message: 'something wents wrong');
      notifyListeners();
    }
  }
  Future<void> getPortfolioMutualFundNextData() async {
    try {
      PortfolioMyMutualFundResponse response = await portfolioSC.getMyMutualFundDataApi(page: pageNo);
      if (response.status == true) {
        portfolioMyMutualFundResponse = response;
        mutualFundList.addAll(response.data!.mutualFundList!);
        notifyListeners();
        pageNo++;
      }
    } catch (e) {
      portfolioMyMutualFundResponse = PortfolioMyMutualFundResponse(status: false, message: 'something wents wrong');
      notifyListeners();
    }
  }

}
