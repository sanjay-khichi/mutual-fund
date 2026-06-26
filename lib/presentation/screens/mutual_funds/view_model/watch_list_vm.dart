import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/watch_list_add_remove_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/watch_list_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/service/watch_list_sc.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mf_method_channel_vm.dart';
import 'package:mf_flutter/presentation/screens/search/model/search_filter_response.dart';

class WatchListVM extends ChangeNotifier {
  int page = 1;
  int pageCount = 10;
  bool isLoading = false;
  bool isLoadingRecently = false;
  String sectorUrl = '';
  String riskUrl = '';
  String sortKeyUrl = '';
  String sortOrderUrl = '';
  bool isRisk = false;
  bool isSort = false;
  WatchListSC watchListSC = WatchListSC();

  WatchListModel watchList = WatchListModel();
  WatchListModel get getWatchList => watchList;
  set setWatchList(WatchListModel val) {
    watchList = val;
    notifyListeners();
  }

  SearchFilterResponse searchFilterResponse = SearchFilterResponse();
  set setSearchFilterResponse(SearchFilterResponse val) {
    searchFilterResponse = val;
    notifyListeners();
  }

  Future<void> fetchWatchList() async {
    try {
      //watchList.data?.clear();
      // watchList = WatchListModel();
      //notifyListeners();
      setWatchList = WatchListModel();
      WatchListModel response = await watchListSC.watchListSC();

      if (response.status == true) {
        setWatchList = response;
      }
    } catch (e) {
      WatchListModel response = WatchListModel(status: false, message: e.toString());
      setWatchList = response;
    }
  }

  Future<void> fetchWatchFilterList() async {
    clearAll();
    try {
      SearchFilterResponse response = await watchListSC.watchListFilterSC();

      if (response.status == true) {
        setSearchFilterResponse = response;
      }
    } catch (e) {
      SearchFilterResponse response = SearchFilterResponse(status: false, message: e.toString());
      setSearchFilterResponse = response;
    }
  }

  bool isWatchList(String id) {
    if (getWatchList.data == null) {
      return false;
    } else {
      if (getWatchList.data!.any((element) => element.appreciateId == id)) {
        return true;
      } else {
        return false;
      }
    }
  }

  Future<void> addRemoveWatchList(String id) async {
    WatchListAddRemoveModel response = await watchListSC.addWatchListSC(id);
    if (response.status == true) {
      if (response.message?.toLowerCase() == "removed successfully from watchlist") {
        commonSnackBar("Fund removed from watchlist", showAction: true, actionText: "undo", onTap: () async {
          await addRemoveWatchList(id);
        });
        fetchWatchList();
      } else {
        commonSnackBar("Fund added to watchlist", showAction: true, actionText: "view now", onTap: () async {
          MfMethodChannel().watchListNativeNavigation(getWatchList.otherData);
          /* if(Platform.isAndroid){
             if(kReleaseMode){
               MfMethodChannel().watchListNativeNavigation(getWatchList.otherData);
             }else{
               CustomNavigation.push(WatchListDetails(otherData: getWatchList.otherData,));
             }

           }else{
             CustomNavigation.push(WatchListDetails(otherData: getWatchList.otherData,));
           }*/
        });
        fetchWatchList();
      }
      // fetchWatchList();
    }
  }

  int getCurrentFilterIndex = 0;

  set setCurrentLeftIndex(int val) {
    getCurrentFilterIndex = val;
    notifyListeners();
  }

  final List<SearchFilterData> _selectedFilterList = <SearchFilterData>[];

  List<SearchFilterData> get getSelectedFilterList => _selectedFilterList;

  final List<String> _multipleValue = [];

  List<String> get getMultipleValue => _multipleValue;

  set setMultipleValue(String val) {
    if (_multipleValue.contains(val)) {
      _multipleValue.remove(val);
    } else {
      _multipleValue.add(val);
    }
    notifyListeners();
  }

  final List<String> _value = [];

  List<String> get getValue => _value;
  set setValue(String val) {
    if (_value.contains(val)) {
      _value.remove(val);
    } else {
      _value.add(val);
    }

    notifyListeners();
  }

  void returnValue(int index) {
    SearchFilterData filterModel =
        SearchFilterData(title: searchFilterResponse.data?[getCurrentFilterIndex].title, items: [
      FilterItems(
          title: searchFilterResponse.data?[getCurrentFilterIndex].items![index].title,
          id: searchFilterResponse.data?[getCurrentFilterIndex].items![index].id,
          isSubList: searchFilterResponse.data?[getCurrentFilterIndex].items![index].isSubList)
    ]);

    if (getSelectedFilterList.isEmpty) {
      _selectedFilterList.add(filterModel);
      setValue = getSelectedFilterList
          .where((element) => element.title == filterModel.title)
          .first
          .items!
          .first
          .id
          .toString();
    } else {
      if (getSelectedFilterList
          .any((element) => element.title == searchFilterResponse.data![getCurrentFilterIndex].title)) {
        getSelectedFilterList
            .where((element) => element.title == searchFilterResponse.data![getCurrentFilterIndex].title)
            .forEach((el1) {
          _selectedFilterList.removeWhere((element) => element.title == el1.title);
          _selectedFilterList.add(filterModel);
          notifyListeners();
          setValue = getSelectedFilterList
              .where((element) => element.title == filterModel.title)
              .first
              .items!
              .first
              .title
              .toString();
        });
      } else {
        _selectedFilterList.add(filterModel);
        notifyListeners();
        setValue = getSelectedFilterList
            .where((element) => element.title == filterModel.title)
            .first
            .items!
            .first
            .title
            .toString();
      }
    }
  }

  bool isSelected(String title, String parentTitle) {
    if (getSelectedFilterList.where((element) => element.title == parentTitle).isEmpty) {
      return false;
    } else {
      return (getSelectedFilterList
          .where((element) => element.title == parentTitle)
          .first
          .items!
          .any((element) => element.title == title));
    }
  }

  String _period = "";

  String get getPeriod => _period;

  set setPeriod(String val) {
    _period = val;
    notifyListeners();
  }

  void subListValue(String title, String id, String sortOrder) {
    getSelectedFilterList.where((element) => element.title == "Sort By").forEach((e1) {
      e1.items?.forEach((e) {
        e.subList = [SubList(subItemTitle: title, id: id, sortOrder: sortOrder)];
        setPeriod = e.subList!.first.subItemTitle!;
      });
    });
  }

  void returnMultipleValue(int index) {
    SearchFilterData filterModel =
        SearchFilterData(title: searchFilterResponse.data?[getCurrentFilterIndex].title, items: [
      FilterItems(
          title: searchFilterResponse.data?[getCurrentFilterIndex].items![index].title,
          id: searchFilterResponse.data?[getCurrentFilterIndex].items![index].id,
          isSubList: searchFilterResponse.data?[getCurrentFilterIndex].items![index].isSubList)
    ]);
    if (getSelectedFilterList.contains(filterModel)) {
      _selectedFilterList.remove(filterModel);
      setMultipleValue = searchFilterResponse.data?[getCurrentFilterIndex].items![index].id ?? '';
      notifyListeners();
    } else {
      _selectedFilterList.add(filterModel);
      setMultipleValue = searchFilterResponse.data?[getCurrentFilterIndex].items![index].id ?? "";
      notifyListeners();
    }
  }

  void filterApply(BuildContext context) async {
    for (SearchFilterData filterData in getSelectedFilterList) {
      if (filterData.title == "Category") {
        for (FilterItems item in filterData.items!) {
          String sectorId = item.id!;
          if (sectorId.isNotEmpty) {
            sectorUrl += '&sectors=${Uri.encodeComponent(sectorId)}';
          }
        }
      }

      if (filterData.title == "Risk") {
        for (FilterItems item in filterData.items!) {
          String riskId = item.id!;
          if (riskId.isNotEmpty) {
            isRisk = true;
            riskUrl = '&risk_value=${Uri.encodeComponent(riskId)}';
          }
        }
      }

      if (filterData.title == "Sort By") {
        debugPrint('enter in Sort By');
        for (FilterItems item in filterData.items!) {
          String sortKey = item.subList?.first.id ?? '';
          String sortOrder = item.subList?.first.sortOrder ?? '';
          if (sortKey.isNotEmpty) {
            isSort = true;
            debugPrint('sortKey.isNotEmpty');
            sortKeyUrl += '&sort_key=${Uri.encodeComponent(sortKey)}';
          }
          if (sortOrder.isNotEmpty) {
            isSort = true;
            debugPrint('sortOrder.isNotEmpty');
            sortOrderUrl += '&sort_order=${Uri.encodeComponent(sortOrder)}';
          }
        }
      }
    }
    debugPrint('final sector url --> $sectorUrl');
    debugPrint('final risk url --> $riskUrl');
    debugPrint('final sort key url --> $sortKeyUrl');
    debugPrint('final sort order url --> $sortOrderUrl');
    Navigator.pop(context);
    isLoading = true;
    page = 1;
    notifyListeners();

    WatchListModel response = await watchListSC.watchListFiltersSC(
        sort: isSort,
        sortOrderUrl: sortOrderUrl,
        sortKeyUrl: sortKeyUrl,
        sectorUrl: sectorUrl,
        riskUrl: riskUrl,
        isRisk: isRisk);

    if (response.status == true) {
      setWatchList = response;
    }
  }

  void clearAll() {
    _period = "";
    _value.clear();
    _selectedFilterList.clear();
    _multipleValue.clear();
    getCurrentFilterIndex = 0;
    sectorUrl = '';
    riskUrl = '';
    sortOrderUrl = '';
    sortKeyUrl = '';
    isRisk = false;
    isSort = false;

    //notifyListeners();
  }
}
