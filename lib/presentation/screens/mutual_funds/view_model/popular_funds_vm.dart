import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/service/popular_funds_sc.dart';
import 'package:mf_flutter/presentation/screens/search/model/global_search_model.dart';

class PopularFundsVM extends ChangeNotifier {
  PopularFundsSC popularFundsSC = PopularFundsSC();

  GlobalSearchResponse popularFundsList = GlobalSearchResponse();

  GlobalSearchResponse get getPopularFundsList => popularFundsList;

  set setPopularFundsList(GlobalSearchResponse val) {
    popularFundsList = val;
    notifyListeners();
  }

  Future<void> fetchPopularFunds(int page) async {
    try {
      popularFundsList = GlobalSearchResponse();
      //notifyListeners();
      GlobalSearchResponse response = await popularFundsSC.popularFundsSC(page, "Popular funds");
      if (response.status == true) {
        setPopularFundsList = response;
      }
    } catch (e) {
      GlobalSearchResponse response = GlobalSearchResponse(status: false, message: e.toString());
      setPopularFundsList = response;
    }
  }
}
