import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/active_mf_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/popular_funds_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/watch_list_vm.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/portfolio_oneday_daily_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/service/portfolio_service.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/porfolio_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:provider/provider.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/fund_category_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/service/fund_category_sc.dart';

class MutualFundsVM extends ChangeNotifier {
  PortfolioSC portfolioSC = PortfolioSC();
  PortfolioOneDayDailyResponse portfolioTotalDailyPLResponse = PortfolioOneDayDailyResponse();

/*  int _currentIndex = 0;
  int get getCurrentIndex => _currentIndex;
  set setCurrentIndex(int val) {
    _currentIndex = val;
    notifyListeners();
  }
  int _currentCardIndex = 0;
  int get getCurrentCardIndex => _currentCardIndex;
  set setCurrentCardIndex(int val) {
    _currentCardIndex = val;
    notifyListeners();
  }*/

  FundCategoryModel fundCategoryList = FundCategoryModel();
  FundCategoryModel get getFundCategoryList => fundCategoryList;
  set setFundCategoryList(FundCategoryModel val) {
    fundCategoryList = val;
    notifyListeners();
  }

  FundCategorySC fundCategorySC = FundCategorySC();
  Future<void> fetchCategoryList() async {
    try {
      FundCategoryModel response = await fundCategorySC.fundCategorySC();
      if (response.status == true) {
        setFundCategoryList = response;
      }
    } catch (e) {
      FundCategoryModel response = FundCategoryModel(status: false, message: e.toString());
      setFundCategoryList = response;
    }
  }

  bool isDashBoardLoaded = false;
  bool get getIsDashBoarLoaded => isDashBoardLoaded;
  set setIsDashBoarLoaded(bool val) {
    isDashBoardLoaded = val;
    notifyListeners();
  }

  Future<void> dashboardApiCalls(BuildContext context) async {
    print("===========dashboardApiCalls");
    print(getIsDashBoarLoaded);
    final popularFundsVM =
        Provider.of<PopularFundsVM>(context, listen: false);
    final watchListVM =
        Provider.of<WatchListVM>(context, listen: false);
    final activeMfVm =
        Provider.of<ActiveMfVm>(context, listen: false);
    final portfolioProvider =
        Provider.of<PortfolioProvider>(context, listen: false);
    portfolioProvider.getPortfolioData();
    getPortfolioData();
    await activeMfVm.fetchKycFlag();
    await watchListVM.fetchWatchList();
    await fetchCategoryList();
    await popularFundsVM.fetchPopularFunds(1);
    setIsDashBoarLoaded = true;
    print("===========EnddashboardApiCalls====>");
    print(getIsDashBoarLoaded);
    notifyListeners();
  }

  int _currentIndex = 0;
  int get getCurrentIndex => _currentIndex;
  set setCurrentIndex(int val){
    _currentIndex = val;
    notifyListeners();
  }
  void getPortfolioData() async {
    try {

      _currentIndex = 0;
      print("======getPortfolioDataMethodChannel=========");
      portfolioTotalDailyPLResponse = PortfolioOneDayDailyResponse();
      PortfolioOneDayDailyResponse response = await portfolioSC.getPortfolioApi(mfId: '');
      print(response.status);
      print(response.data?.avgNav);
      if (response.status == true) {
        portfolioTotalDailyPLResponse = response;
        notifyListeners();
      }
    } catch (e) {
      PortfolioOneDayDailyResponse response =
          PortfolioOneDayDailyResponse(status: false, message: e.toString());
      portfolioTotalDailyPLResponse = response;
      notifyListeners();
    }
  }
}

enum NavigateEnum { missedSip, activeSip, upcomingSip, watchList, topPicks, popularMf }
