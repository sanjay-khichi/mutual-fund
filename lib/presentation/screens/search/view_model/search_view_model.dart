import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/service/popular_funds_sc.dart';
import 'package:mf_flutter/presentation/screens/search/model/global_search_model.dart';
import 'package:mf_flutter/presentation/screens/search/model/recently_viewed_response.dart';
import 'package:mf_flutter/presentation/screens/search/model/search_filter_response.dart';
import 'package:mf_flutter/presentation/screens/search/service/global_search_service.dart';
import 'package:rxdart/rxdart.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';

class SearchFilterVM extends ChangeNotifier {
  bool isInitialSearchPage = true;
  final subject = PublishSubject<String>();
  bool isLoading = false;
  bool isLoadingRecently = false;
  GlobalSearchResponse globalSearchResponse = GlobalSearchResponse();
  SearchFilterResponse searchFilterResponse = SearchFilterResponse();
  RecentlyViewedResponse recentlyViewedResponse = RecentlyViewedResponse();
  // late ScrollController scrollController;
  //late ScrollController scrollControllerRecently;
  GlobalSearchSC globalSearchSC = GlobalSearchSC();
  TextEditingController controller = TextEditingController();
  bool sort = false;
  List<ListOfHits> commonSearchList = [];
  bool isFirstLoadRunning = false;
  bool isLoadMoreRunning = false;
  bool hasNextPage = true;
  int page = 1;
  int pageCount = 10;
  int _filterCount = 0;
  final List<SearchFilterData> _filterList = [];

  List<RecentlyViewedData>? recentlyViewedList = [];
  bool isFirstLoadRunningRecently = false;
  bool isLoadMoreRunningRecently = false;
  bool hasNextPageRecently = true;
  int pageRecently = 1;
  int pageCountRecently = 30;

  String sectorUrl = '';
  String riskUrl = '';
  String sortKeyUrl = '';
  String sortOrderUrl = '';
  bool isRisk = false;
  bool isSort = false;

  PopularFundsSC popularFundsSC = PopularFundsSC();

  GlobalSearchResponse popularFundsList = GlobalSearchResponse();

  GlobalSearchResponse get getPopularFundsList => popularFundsList;

  int get filterCount => _filterCount;

  set setFilterCount(int i) {
    if (_filterCount != i) {
      _filterCount = i;
      notifyListeners();
    }
    // if (check) {
    //   value.setFilterCount =
    //       value.filterCount + 1;
    // } else {
    //   value.setFilterCount =
    //       value.filterCount - 1;
    // }
  }

  set setPopularFundsList(GlobalSearchResponse val) {
    popularFundsList = val;
    notifyListeners();
  }

  set setNextFundSchemeList(GlobalSearchResponse val) {
    if (val.data != null) {
      val.data!.hits!.listOfHits?.forEach((element) {
        popularFundsList.data!.hits!.listOfHits?.add(element);
      });
    }
    notifyListeners();
  }

  SearchFilterVM() {
    subject.stream.debounceTime(const Duration(milliseconds: 1000)).listen((text) {
      if (text.isEmpty) {
        isLoading = false;
      } else {
        isLoading = true;
        getGlobalSearchData(query: text.trim(), pageSize: pageCount.toString(), page: page.toString());
      }
      notifyListeners();
    });
  }

  Future<GlobalSearchResponse> getGlobalSearchData(
      {required String query, required String page, required String pageSize}) async {
    try {
      GlobalSearchResponse response = await globalSearchSC.globalSearchApi(
          page: page,
          pageSize: pageSize,
          query: query,
          sort: isSort,
          sortOrderUrl: sortOrderUrl,
          sortKeyUrl: sortKeyUrl,
          sectorUrl: sectorUrl,
          riskUrl: riskUrl,
          isRisk: isRisk);
      if (response.status == true) {
        isLoading = false;
        globalSearchResponse = response;
        commonSearchList.clear();
        commonSearchList.addAll(response.data?.hits?.listOfHits ?? []);
      } else {
        commonSearchList.clear();
        isLoading = false;
      }
    } on Exception {
      commonSearchList.clear();
      isLoading = false;
    }
    notifyListeners();
    return globalSearchResponse;
  }

  void searchButtonPressed() {
    page = 1;
    isInitialSearchPage = false;
    notifyListeners();
  }

  void searchReset() {
    isInitialSearchPage = true;
    page = 1;
    commonSearchList.clear();
    notifyListeners();
  }

  int getCurrentFilterIndex = 0;

  set setCurrentLeftIndex(int val) {
    getCurrentFilterIndex = val;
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

  String _period = "";

  String get getPeriod => _period;

  set setPeriod(String val) {
    _period = val;
    notifyListeners();
  }

  List<SearchFilterData> get getFilterList => _filterList;

  final List<SearchFilterData> _selectedFilterList = <SearchFilterData>[];

  List<SearchFilterData> get getSelectedFilterList => _selectedFilterList;

  void returnValue(int index) {
    SearchFilterData filterModel =
        SearchFilterData(title: searchFilterResponse.data?[getCurrentFilterIndex].title, items: [
      FilterItems(
          title: searchFilterResponse.data?[getCurrentFilterIndex].items![index].title,
          id: searchFilterResponse.data?[getCurrentFilterIndex].items![index].id,
          sortOrder: searchFilterResponse.data?[getCurrentFilterIndex].items![index].sortOrder,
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

    printSelectedFilterList();
  }

  void printSelectedFilterList() {
    print("Selected Filter List:");
    for (var item in _selectedFilterList) {
      print("Title: ${item.title}");
      for (var subItem in item.items!) {
        print("  Subitem Title: ${subItem.title}, ID: ${subItem.id}");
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

  void returnMultipleValue(int index) {
    SearchFilterData filterModel = SearchFilterData(title: searchFilterResponse.data?[getCurrentFilterIndex].title, items: [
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

  void subListValue(String title, String id, String sortOrder) {
    getSelectedFilterList.where((element) => element.title == "Sort By").forEach((e1) {
      e1.items?.forEach((e) {
        e.subList = [SubList(subItemTitle: title, id: id, sortOrder: sortOrder)];
        setPeriod = e.subList!.first.subItemTitle!;
      });
    });
  }

  Future<void> getFilterData(String type) async {
    clearAll();
    try {
      // print("${Constants.baseAaiUrl}v1/get_filter_sort_values/?search_type=${type.trim()}");
      SearchFilterResponse response = await globalSearchSC.filterSearchApi(type: type);
      if (response.status == true) {
        isLoading = false;
        List<SearchFilterData> localData = [];
        response.data?.forEach((element) {
          if (element.items.toString() != '[]') {
            debugPrint('if ${element.items}');
            localData.add(element);
          } else {
            debugPrint('else ${element.items}');
          }
        });
        searchFilterResponse = SearchFilterResponse(data: localData);
      } else {
        isLoading = false;
      }
    } on Exception {
      isLoading = false;
    }
    notifyListeners();
  }

  void performMultiSelectAction(String s, bool bool) {}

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
    getGlobalSearchData(query: controller.text.trim(), pageSize: pageCount.toString(), page: page.toString());
    notifyListeners();
  }

  Future<void> recentlyViewData(String pageRecently, String pageSizeRecently) async {
    isLoadingRecently = true;
    isFirstLoadRunningRecently = true;
    try {
      RecentlyViewedResponse response =
          await globalSearchSC.recentlyViewedApi(pageRecently, pageSizeRecently);
      if (response.status == true) {
        isLoadingRecently = false;
        isFirstLoadRunning = false;
        recentlyViewedResponse = response;
        recentlyViewedList = List.from(recentlyViewedResponse.data ?? []);
      } else {
        recentlyViewedList?.addAll([]);
        isLoadingRecently = false;
        isFirstLoadRunningRecently = false;
      }
    } on Exception {
      recentlyViewedList?.addAll([]);
      isLoadingRecently = false;
      isFirstLoadRunningRecently = false;
    }
    notifyListeners();
  }

  void filterApply(BuildContext context, String type) {
    for (SearchFilterData filterData in getSelectedFilterList) {
      if (filterData.title == "Category") {
        for (FilterItems item in filterData.items!) {
          String sectorId = item.id!;
          if (sectorId.isNotEmpty) {
            if (type.isEmpty) {
              sectorUrl += '&sectors=${Uri.encodeComponent(sectorId)}';
            } else {
              sectorUrl += '&category=${Uri.encodeComponent(sectorId)}';
            }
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
        for (FilterItems item in filterData.items!) {
          String sortKey;
          String? sortOrder;
          if(item.sortOrder!=null){
            sortOrder = item.sortOrder!;
          }
          if(item.isSubList==true){
            sortOrder = item.subList!.first.sortOrder!;
          }
          if (item.title!.contains('Returns High')) {
            sortKey = item.subList?.first.id ?? '';
          } else {
            sortKey = item.id ?? '';
            //sortOrder = item.id ?? '';
          }
          if (sortKey.isNotEmpty) {
            sort = true;
            isSort = true;
            debugPrint('sortKey.isNotEmpty');
            sortKeyUrl = '&sort_key=${Uri.encodeComponent(sortKey)}';
          }
          if (sortOrder!=null) {
            sort = true;
            isSort = true;
            debugPrint('sortOrder.isNotEmpty');
            sortOrderUrl = '&sort_order=${Uri.encodeComponent(sortOrder)}';
          }
        }
      }
    }
    //&sort=true&sort_key=ExpenseRatio&sort_order=asc
    // print(
    // '${Constants.baseAaiUrl}v2/rkd/search_company/?query_string=${controller.text}&page=$page&page_size=$pageCount&trade_type=common&assets=MF&risk=$isRisk&sort=$sort$sectorUrl$riskUrl$sortOrderUrl$sortKeyUrl');
    print(controller.text.isEmpty
        ? '${Constants.baseAaiUrl}v2/rkd/search_company/?page=$page&page_size=$pageCount&trade_type=common&assets=MF&query_string=*&risk=$isRisk&sort=$sort$sectorUrl$riskUrl$sortOrderUrl$sortKeyUrl'
        : '${Constants.baseAaiUrl}v2/rkd/search_company/?page=$page&page_size=$pageCount&trade_type=common&assets=MF&query_string=${controller.text}&risk=$isRisk&sort=$sort$sectorUrl$riskUrl$sortOrderUrl$sortKeyUrl');
    debugPrint('final sector url --> $sectorUrl');
    debugPrint('final risk url --> $riskUrl');
    debugPrint('final sort key url --> $sortKeyUrl');
    debugPrint('final sort order url --> $sortOrderUrl');
    Navigator.pop(context);
    isLoading = true;
    page = 1;
    notifyListeners();
    getGlobalSearchData(query: controller.text.trim(), pageSize: pageCount.toString(), page: page.toString())
        .then((value) {
      if (value.status!) setPopularFundsList = value;
    });
  }

  Future<void> getFundData(int newPage, String type) async {
    popularFundsList = GlobalSearchResponse();
    GlobalSearchResponse response = await popularFundsSC.popularFundsSC(newPage, type);
    if (response.status == true) {
      setPopularFundsList = response;
    }
  }

  int pageNo = 1;
  Future<void> nextPage(String type) async {
    if (getPopularFundsList.data?.hits?.total?.value != getPopularFundsList.data!.hits!.listOfHits!.length) {
      pageNo++;
      GlobalSearchResponse response = await popularFundsSC.popularFundsSC(pageNo, type);

      if (response.status == true) {
        setNextFundSchemeList = response;
      }
    }
  }

  Future<void> nativeSearch() async {
    try {
      const MethodChannel searchChannel = MethodChannel('getAccess');
      searchChannel.setMethodCallHandler((call) async {
        if (call.method == 'searchData') {
          String searchText = call.arguments as String;

          if (searchText.isEmpty) {
            searchReset();
          }
          if (searchText.length >= 4) {
            searchButtonPressed();
            subject.add(searchText);
          }
        }
      });
    } catch (e) {
      rethrow;
    }
  }
}
