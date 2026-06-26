import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/return_calculator_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/return_chart_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/return_year_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/service/fund_detail_return_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';

class ReturnFundDetailVM extends ChangeNotifier {
  FundDetailReturnSC fundDetailReturnSC = FundDetailReturnSC();
  ReturnCalculatorResponse returnCalculatorResponse = ReturnCalculatorResponse();
  ReturnYearModelResponse returnYearModelResponse = ReturnYearModelResponse();
  List<String> fundSpanList = <String>[];
  FundReturnChartResponse fundReturnChartResponse = FundReturnChartResponse();
  bool _isLoading = false;
  String? appreciateId;
  bool _disposed = false;

  bool get isLoading => _isLoading;
  int _selectedChipIndex = 0;

  int get selectedChipIndex => _selectedChipIndex;
  String _selectedPeriod = "";

  String get selectedPeriod => _selectedPeriod;

  bool _isExpandedReturnCalculator = true;
  bool _isExpandedFundReturn = true;
  bool _isExpandedRiskMeter = true;

  bool get isExpandedReturnCalculator => _isExpandedReturnCalculator;

  bool get isExpandedFundReturn => _isExpandedFundReturn;

  bool get isExpandedRiskMeter => _isExpandedRiskMeter;

  Timer? _debounceTimer;
  List<String> durations = ["1 Y", "3 Y", "5 Y"];
  List<String> nameList = ['Low', 'Balance', 'High', 'Very High'];

  TextEditingController investmentAmountController = TextEditingController(text: '5,000');

  String sliderAmt = '5000';

  TextEditingController get getInvestmentAmountController => investmentAmountController;

  set setSliderAmt(String v) {
    sliderAmt = v;
    notifyListeners();
  }

  set setInvestmentAmountController(String val) {
    final result = NumberFormat.simpleCurrency(decimalDigits: 0, name: "")
        .format(int.parse(val.replaceAll(',', '')).roundToDouble());
    investmentAmountController.text = result;
    // investmentAmountController.selection =
    //     TextSelection.collapsed(offset: investmentAmountController.text.length);
    debounceApiCall(
        companyId: appreciateId!,
        companyIdType: 'appreciate_id',
        investmentAmount: investmentAmountController.text,
        period: selectedPeriod.toString());
    notifyListeners();
  }

  void debounceApiCall(
      {required String companyId,
      required String companyIdType,
      required String investmentAmount,
      required String period}) {
    if (_debounceTimer != null && _debounceTimer!.isActive) {
      _debounceTimer!.cancel();
    }
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      fetchFundDetailReturnCalculatorData(
              companyId: companyId,
              investmentAmount: investmentAmount,
              period: period,
              companyIdType: companyIdType)
          .then((data) {})
          .catchError((error) {});
    });
  }

  void setChipValue(int value, String? appreciate, [List<DataYearList>? value1]) {
    _selectedChipIndex = value;
    // _selectedPeriod = (returnYearModelResponse.data?[value].id) ?? value1![value].id!;
    _selectedPeriod = fundSpanList[value];
    debounceApiCall(
        companyId: appreciate ?? appreciateId!,
        companyIdType: 'appreciate_id',
        investmentAmount: investmentAmountController.text,
        period: selectedPeriod.toString());
    notifyListeners();
  }

  double currentValue(String value, double min) {
    if (isNotEmptyCondition(value)) {
      final result = value.replaceAll(",", "");
      if (double.tryParse(result)! < min) {
        return min;
      } else {
        return double.tryParse(result)!;
      }
    } else {
      return min;
    }
  }

  Future<void> fetchFundDetailReturnCalculatorData(
      {required String companyId,
      required String companyIdType,
      required String investmentAmount,
      required String period}) async {
    // _isLoading = true;
    try {
      ReturnCalculatorResponse response = await fundDetailReturnSC.fundDetailReturnApi(
          companyIdType: companyIdType,
          companyId: companyId,
          investmentAmount: investmentAmount.replaceAll(',', ''),
          period: period);
      if (response.status == true) {
        // _isLoading = false;
        returnCalculatorResponse = response;
      } else {
        // _isLoading = false;
      }
    } on Exception {
      returnCalculatorResponse = ReturnCalculatorResponse();
    }
    notifyListeners();
  }

  Future<void> fetchReturnChartData({required String companyId, required String companyIdType}) async {
    try {
      _isLoading = true;
      FundReturnChartResponse response =
          await fundDetailReturnSC.fetchReturnChartApi(companyId: companyId, companyIdType: companyIdType);
      if (response.status == true) {
        _isLoading = false;
        fundReturnChartResponse = response;
      } else {
        fundReturnChartResponse = FundReturnChartResponse(status: false);
        _isLoading = false;
      }
    } on Exception {
      fundReturnChartResponse = FundReturnChartResponse(status: false);
      _isLoading = false;
    }
    notifyListeners();
  }

  bool isReturnYearListApiCalled = false;

  Future<List<DataYearList>> fetchReturnYearListApi(
      {required String companyId, required String companyIdType}) async {
    print('fetchReturnYearListApi called');
    try {
      _isLoading = true;
      ReturnYearModelResponse response =
          await fundDetailReturnSC.fetchReturnYearListApi(companyId: companyId, companyIdType: companyIdType);
      if (response.status == true) {
        print('fetchReturnYearListApi true');
        _isLoading = false;
        returnYearModelResponse = response;
        List<String> mnthList = [];
        List<String> yearList = [];
        returnYearModelResponse.data?.forEach((element) {
          if (element.id!.contains('Y')) {
            yearList.add(element.displayText ?? '');
          } else if (element.id!.contains('M')) {
            mnthList.add(element.displayText ?? '');
          }
          print('element.id: ${element.id}');
        });
        mnthList.sort(compareIntPrefixes);
        yearList.sort(compareIntPrefixes);
        List<String> tempFunds = <String>[];

        for (var element in yearList.reversed) {
          tempFunds.add(element);
        }
        for (var element in mnthList.reversed) {
          tempFunds.add(element);
        }
        // yearList.reversed.forEach((element) {
        //   tempFunds.add(element);
        // });
        // mnthList.reversed.forEach((element) {
        //   tempFunds.add(element);
        // });

        fundSpanList = tempFunds.take(3).toList();
        fundSpanList = fundSpanList.reversed.toList();
        _selectedPeriod = returnYearModelResponse.data?.first.id ?? "";
        notifyListeners();
        return returnYearModelResponse.data ?? [];
      } else {
        _isLoading = false;
        notifyListeners();
        commonSnackBar(
          "Something went wrong",
          showAction: false,
        );
        return [];
      }
    } on Exception {
      _isLoading = false;
      notifyListeners();
      commonSnackBar(
        "Something went wrong",
        showAction: false,
      );
      return [];
    }
  }

  int? parseIntPrefix(String s) {
    var re = RegExp(r'(-?[0-9]+).*');
    var match = re.firstMatch(s);
    if (match == null) {
      return null;
    }
    return int.parse(match.group(1) ?? '');
  }

  int compareIntPrefixes(String a, String b) {
    var aValue = parseIntPrefix(a);
    var bValue = parseIntPrefix(b);
    if (aValue != null && bValue != null) {
      return aValue - bValue;
    }

    if (aValue == null && bValue == null) {
      // If neither string has an integer prefix, sort the strings lexically.
      return b.compareTo(a);
    }

    // Sort strings with integer prefixes before strings without.
    if (aValue == null) {
      return 1;
    } else {
      return -1;
    }
  }

  double riskoMeterValue(String riskometer) {
    if (riskometer == 'low') {
      return 12.5;
    } else if (riskometer == 'balanced') {
      return 37.5;
    } else if (riskometer == 'moderately high' || riskometer == 'high') {
      return 62.5;
    } else if (riskometer == 'very high') {
      return 87.5;
    } else {
      return 0;
    }
  }

  void updateReturnCalculatorExpansion() {
    _isExpandedReturnCalculator = !_isExpandedReturnCalculator;
    notifyListeners();
  }

  void updateFundTableExpansion() {
    _isExpandedFundReturn = !_isExpandedFundReturn;
    notifyListeners();
  }

  void updateRiskMeterExpansion() {
    _isExpandedRiskMeter = !_isExpandedRiskMeter;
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

  String formatValue(double? value) {
    if (value != null) {
      return value.toStringAsFixed(2);
    } else {
      return '-';
    }
  }
}
