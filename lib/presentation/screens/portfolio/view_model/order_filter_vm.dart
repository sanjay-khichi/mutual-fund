import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/filter_status_map.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/order_filter_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/service/portfolio_service.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/portfolio_detail_vm.dart';

class OrderFilterVM extends ChangeNotifier {
  late List<FilterData> orderStatusFilterList = [];
  OrderFilterResponse? orderFilterResponse;
  PortfolioSC portfolioSC = PortfolioSC();
  int _currentFilterIndex = 0;
  DateTime? fromDate;
  DateTime? toDate;

  String? _value = "";

  String? get getValue => _value;

  set setValue(String val) {
    _value = val;
    notifyListeners();
  }

  int get getCurrentFilterIndex => _currentFilterIndex;
  final List<FilterData> _selectedFilterList = <FilterData>[];

  List<FilterData> get getSelectedFilterList => _selectedFilterList;
  final List<String> _multipleValue = [];

  List<String> get getMultipleValue => _multipleValue;

  List<FilterData> get getFilterList => orderStatusFilterList;

  set setMultipleValue(List<String> val) {
    val.forEach((element) {
      if (_multipleValue.contains(element)) {
        _multipleValue.remove(element);
      } else {
        _multipleValue.add(element);
      }
    });
    notifyListeners();
  }

  set setCurrentFilterIndex(int val) {
    _currentFilterIndex = val;
    notifyListeners();
  }

  String returnMultipleValue(int index) {
    print("===========");
    print(getFilterList[getCurrentFilterIndex].categoryItems![index].value);
    print(orderStatusFilterList.toString());
    FilterData filterModel = FilterData(
        category: getFilterList[getCurrentFilterIndex].category,
        categoryItems: [
          OrderFilterItems(
              value: getFilterList[getCurrentFilterIndex].categoryItems![index]
                  .value,
              title: getFilterList[getCurrentFilterIndex].categoryItems![index]
                  .title,
              isCustomDate: getFilterList[getCurrentFilterIndex]
                  .categoryItems![index].isCustomDate,
              isMultiSelect: getFilterList[getCurrentFilterIndex]
                  .categoryItems![index].isMultiSelect
          )
        ]);

    print("========filterModel======");
    print(filterModel.index);
    print(filterModel.category);
    filterModel.categoryItems?.forEach((element) {
      print(element.title);
      print(element.value.length);
    });
    print(getSelectedFilterList.length);
    print("========getSelectedFilterList======");
    getSelectedFilterList.forEach((element) {
      element.categoryItems?.forEach((element1) {
        print(element1.title);
        print(element1.value.length);
      });
    });

    if(_selectedFilterList.isNotEmpty){_selectedFilterList.forEach((element) {
      element.categoryItems?.forEach((element2) {
        element2.value.forEach((element3) {
          if (getFilterList[getCurrentFilterIndex].categoryItems![index].value
              .contains(element3)) {
            print("===========element3");
            print(element3);
            print(element3);
            element2.value.remove(element3);
          } else {
            _selectedFilterList.add(filterModel);
            notifyListeners();
            setMultipleValue =
                getFilterList[getCurrentFilterIndex].categoryItems![index]
                    .value;
          }
        });
      });
    });
  }else{
      print("================ v");
    _selectedFilterList.add(filterModel);
    notifyListeners();
    setMultipleValue = getFilterList[getCurrentFilterIndex].categoryItems![index].value;
    }

    print("================getMultipleValue");
    print(getFilterList[getCurrentFilterIndex].categoryItems![index].value.length);
    print(getMultipleValue.length);

    // if (getSelectedFilterList.any((element) => element.categoryItems!
    //     .any((el1) => el1.value == getFilterList[getCurrentFilterIndex].categoryItems![index].value))) {
    //   _selectedFilterList.removeWhere((element) => element.categoryItems!
    //       .any((el1) => el1.value == getFilterList[getCurrentFilterIndex].categoryItems![index].value));
    //   notifyListeners();
    //   setMultipleValue = getFilterList[getCurrentFilterIndex].categoryItems![index].value;
    // } else {
    //   _selectedFilterList.add(filterModel);
    //   notifyListeners();
    //   setMultipleValue = getFilterList[getCurrentFilterIndex].categoryItems![index].value;
    //
    // }

    return getValue!;
  }

  String returnValue(int index, value, {DateTime? fromDate, DateTime? toDate}) {
    FilterData filterModel = FilterData(category: getFilterList[getCurrentFilterIndex].category, categoryItems: [
      OrderFilterItems(
          title: getFilterList[getCurrentFilterIndex].categoryItems![index].title,
          value: getFilterList[getCurrentFilterIndex].categoryItems![index].value,
          isMultiSelect: getFilterList[getCurrentFilterIndex].categoryItems![index].isMultiSelect,
          isCustomDate: getFilterList[getCurrentFilterIndex].categoryItems![index].isCustomDate,
          fromDate: getFilterList[getCurrentFilterIndex].categoryItems![index].isCustomDate
              ? fromDate
              : getFilterList[getCurrentFilterIndex].categoryItems![index].fromDate,
          toDate: getFilterList[getCurrentFilterIndex].categoryItems![index].isCustomDate
              ? toDate
              : getFilterList[getCurrentFilterIndex].categoryItems![index].toDate)
    ]);

    if (getSelectedFilterList.where((element) => element.category == value).isEmpty) {
      _selectedFilterList.add(filterModel);
      setValue = getSelectedFilterList
          .where((element) => element.category == filterModel.category)
          .first
          .categoryItems!
          .first
          .value.first;
    } else {
      getSelectedFilterList.where((element) => element.category == value).forEach((el1) {
        _selectedFilterList.removeWhere((element) => element.category == value);
        _selectedFilterList.add(filterModel);
        notifyListeners();
        setValue = getSelectedFilterList
            .where((element) => element.category == value)
            .first
            .categoryItems!
            .first
            .value.first;
      });
    }

    return getValue!;
  }


  List<String> selectedId = [];
  List<String> get getSelectedId => selectedId;
  set setSelectedId(String val){
    if(selectedId.contains(val)){
      selectedId.remove(val);
    }else{
      selectedId.add(val);
    }
    notifyListeners();
  }


  void clearValue() {
    _value = "";
    _selectedFilterList.clear();
    _multipleValue.clear();
    _currentFilterIndex = 0;
    selectedId.clear();
    // orderStatusId.clear();
    fromDate = null;
    toDate = null;
    fromEditingController.clear();
    toEditingController.clear();
    //notifyListeners();
  }

  Future<void> getOrderFilterData() async {
    OrderFilterResponse response = await portfolioSC.getOrderFilterApi();
    print("==========response========");
    print(response.toString());
    if (response.status == true) {
      orderFilterResponse = response;
      addFilterMappingData(orderFilterResponse!);
      addFilterData(orderFilterResponse!);
    }
    notifyListeners();
  }

  StatusMap _statusMap = StatusMap(failed: [],pending: [],processing: [],success: []);
  StatusMap get getStatusMap => _statusMap;
  set setStatusMap(StatusMap val){
    _statusMap = val;
    notifyListeners();
  }

  void addFilterMappingData(OrderFilterResponse response) {
    Map<String, List<String>> statusMap = {
      'failed': [],
      'success': [],
      'processing': [],
      'pending': [],
    };

    for (var data in response.data!) {
      switch (data.systemText) {
        case 'failed':
        case 'payment_failed':
          statusMap['failed']!.add(data.id!);
          break;
        case 'success':
          statusMap['success']!.add(data.id!);
          break;
        case 'confirmed':
        case 'processing':
          statusMap['processing']!.add(data.id!);
          break;
        case 'pending':
        case 'payment_pending':
        case 'payment_initiated':
          statusMap['pending']!.add(data.id!);
          break;
      // Ignore other statuses
      }
    }

    print("Failed Status IDs: ${statusMap['failed']}");
    print("Success Status IDs: ${statusMap['success']}");
    print("Processing Status IDs: ${statusMap['processing']}");
    print("Pending Status IDs: ${statusMap['pending']}");

    setStatusMap = StatusMap.fromMap(statusMap);
    // You can now use statusMap as needed in your application
  }

  DateTime createCustomDateItem(int monthsAgo) {
    DateTime currentDate = DateTime.now();
    DateTime fromDate = DateTime(
      currentDate.year,
      currentDate.month - monthsAgo,
      currentDate.day,
    );
    debugPrint('from date ------ $fromDate');
    return fromDate;
  }

  void addFilterData(OrderFilterResponse orderFilterResponse) {
    orderStatusFilterList = [
      FilterData(
        category: "Order status",
        categoryItems: [
          ...getStatusMap.toMap().entries.toList().map((item) {
            print("===========Mapping");
            print(item.key);
            print(item.value.length);
            return OrderFilterItems(
              title: item.key ,
              value: item.value ,
              isCustomDate: false,
              isMultiSelect: true,
            );
          }),

        ],
      ),
      FilterData(category: 'Date', categoryItems: [
        OrderFilterItems(
            title: "Last 3 months",
            value: ["last_3_months"],
            isCustomDate: false,
            isMultiSelect: false,
            fromDate: createCustomDateItem(3),
            toDate: DateTime.now()),
        OrderFilterItems(
            title: "Last 6 months",
            value: ["last_6_months"],
            isCustomDate: false,
            isMultiSelect: false,
            fromDate: createCustomDateItem(6),
            toDate: DateTime.now()),
        OrderFilterItems(
            title: "Last 9 months",
            value: ["last_9_months"],
            isCustomDate: false,
            isMultiSelect: false,
            fromDate: createCustomDateItem(9),
            toDate: DateTime.now()),
        OrderFilterItems(
            title: "Last 12 months",
            value: ["last_12_months"],
            isCustomDate: false,
            isMultiSelect: false,
            fromDate: createCustomDateItem(12),
            toDate: DateTime.now()),
        OrderFilterItems(
            title: "Custom Date",
            value: ["custom_date"],
            isCustomDate: true,
            isMultiSelect: false,
            fromDate: DateTime.now(),
            toDate: DateTime.now()),
      ])
    ];
    notifyListeners();
    debugPrint('order filter list - ${orderStatusFilterList.length}');

    for (FilterData filterData in orderStatusFilterList) {
      print('Category: ${filterData.category}');
      print('Index: ${filterData.index}');

      for (OrderFilterItems filterItem in filterData.categoryItems ?? []) {
        print('  Title: ${filterItem.title}');
        print('  Value: ${filterItem.value}');
        print('  Is Custom Date: ${filterItem.isCustomDate}');
        print('  Is Multi-Select: ${filterItem.isMultiSelect}');
        print('  Is fromDate: ${filterItem.fromDate}');
        print('  Is toDate: ${filterItem.toDate}');
      }

      print('------------------------');
    }
  }

  TextEditingController  fromEditingController = TextEditingController();
  TextEditingController  get getFromEditingController => fromEditingController;
  set setFromEditingController(String val){
    fromEditingController.text = val;
    notifyListeners();
  }

  TextEditingController  toEditingController = TextEditingController();
  TextEditingController  get getToEditingController => toEditingController;
  set setToEditingController(String val){
    toEditingController.text = val;
    notifyListeners();
  }
}
