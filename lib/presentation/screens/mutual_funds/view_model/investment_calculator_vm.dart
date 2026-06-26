import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mf_method_channel_vm.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class InvestmentCalculatorVM extends ChangeNotifier {
  int _currentIndex = 2;
  int get getCurrentIndex => _currentIndex;
  set setCurrentIndex(int val) {
    _currentIndex = val;
    notifyListeners();
  }

  InvestmentOption _selectedOption = InvestmentOption.knowInvestmentAmount;
  InvestmentOption get getSelectedOption => _selectedOption;
  set setSelectionOption(InvestmentOption val) {
    _selectedOption = val;
    notifyListeners();
  }

  TextEditingController targetInvestmentController = TextEditingController();
  TextEditingController get getTargetInvestmentController => targetInvestmentController;
  set setTargetInvestmentController(String val) {
    final result =
        NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(int.parse(val).roundToDouble());
    targetInvestmentController.text = result;
    targetInvestmentController.selection =
        TextSelection.collapsed(offset: targetInvestmentController.text.length);
    notifyListeners();
  }

  TextEditingController monthlyInvestmentController = TextEditingController();
  TextEditingController get getMonthlyInvestmentController => monthlyInvestmentController;
  set setMonthlyInvestmentController(String val) {
    final result =
        NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(int.parse(val).roundToDouble());
    monthlyInvestmentController.text = result;
    monthlyInvestmentController.selection =
        TextSelection.collapsed(offset: monthlyInvestmentController.text.length);
    notifyListeners();
  }

  TextEditingController totalInvestmentController = TextEditingController();
  TextEditingController get getTotalInvestmentController => totalInvestmentController;
  set setTotalInvestmentController(String val) {
    final result =
        NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(int.parse(val).roundToDouble());
    totalInvestmentController.text = result;
    totalInvestmentController.selection =
        TextSelection.collapsed(offset: totalInvestmentController.text.length);
    notifyListeners();
  }

  TextEditingController timePeriodInvestmentController = TextEditingController();
  TextEditingController get getTimePeriodInvestmentController => timePeriodInvestmentController;
  set setTimePeriodInvestmentController(String val) {
    timePeriodInvestmentController.text = val;
    timePeriodInvestmentController.selection =
        TextSelection.collapsed(offset: timePeriodInvestmentController.text.length);
    notifyListeners();
  }

  TextEditingController rateInvestmentController = TextEditingController();
  TextEditingController get getRateInvestmentController => rateInvestmentController;
  set setRateInvestmentController(String val) {
    rateInvestmentController.text = val;
    rateInvestmentController.selection =
        TextSelection.collapsed(offset: rateInvestmentController.text.length);
    notifyListeners();
  }

  void init() {
    final result = NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(500.roundToDouble());
    monthlyInvestmentController.text = result;
    totalInvestmentController.text = result;
    timePeriodInvestmentController.text = "10";
    rateInvestmentController.text = "12";
    targetInvestmentController.text = result;
  }

  String riskLevel(double userSelection,BuildContext context) {
    if (userSelection < 10) {
      return AppLocalizations.of(context)!.low_risk;
    } else if (userSelection >= 10 && userSelection < 14) {
      return AppLocalizations.of(context)!.balanced_risk;
    } else if (userSelection >= 14 && userSelection < 17) {
      return AppLocalizations.of(context)!.high_risk;
    } else {
      return AppLocalizations.of(context)!.very_high_risk;
    }
  }

  String calculateFormula(int type, InvestmentOption option) {
    /* if (type == 0) {
      if (option == InvestmentOption.knowInvestmentAmount) {
        int monthlyInvestment = isNotEmptyCondition(monthlyInvestmentController.text)
            ? int.tryParse(monthlyInvestmentController.text.replaceAll(",", ""))!
            : 0;
        int principal = 0;
        if (monthlyInvestment >= 500) {
          principal = monthlyInvestment;
        } else {
          principal = 500;
        }
        double rateOfInterest = (((double.tryParse(isNotEmptyCondition(rateInvestmentController.text)
                    ? rateInvestmentController.text
                    : "1")! /
                12)) /
            100); // Periodic rate of interest (12% annual rate / 12 months)
        int numberOfPayments = 12 *
            int.parse(isNotEmptyCondition(timePeriodInvestmentController.text)
                ? timePeriodInvestmentController.text
                : "1"); // Number of payments you have made
        double maturityAmount = 0;
        maturityAmount = principal *
            ((pow(1 + rateOfInterest, numberOfPayments) - 1) / rateOfInterest) *
            (1 + rateOfInterest);
        final result =
            NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(maturityAmount.roundToDouble());
        return result;
      } else {
        int monthlyInvestment = isNotEmptyCondition(targetInvestmentController.text)
            ? int.tryParse(targetInvestmentController.text.replaceAll(",", ""))!
            : 0;
        int principal = 0;
        if (monthlyInvestment >= 500) {
          principal = monthlyInvestment;
        } else {
          principal = 500;
        }
        final result =
            NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(principal.roundToDouble());
        return result;
      }
    }
    else {*/
    if (option == InvestmentOption.knowInvestmentAmount) {
      int monthlyInvestment = isNotEmptyCondition(totalInvestmentController.text)
          ? int.tryParse(totalInvestmentController.text.replaceAll(",", ""))!
          : 0;
      int principal = 0;
      if (monthlyInvestment >= 500) {
        principal = monthlyInvestment;
      } else {
        principal = 500;
      }
      double rate = double.tryParse(
              isNotEmptyCondition(rateInvestmentController.text) ? rateInvestmentController.text : "1") ??
          0;
      int years = int.tryParse(isNotEmptyCondition(timePeriodInvestmentController.text)
              ? timePeriodInvestmentController.text
              : "1") ??
          0;
      double n = 1; // Compounded semi-annually
      num returns = principal * pow(1 + (rate / (n * 100)), n * years);
      String result = NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(returns.roundToDouble());
      return result;
    } else {
      int monthlyInvestment = isNotEmptyCondition(targetInvestmentController.text)
          ? int.tryParse(targetInvestmentController.text.replaceAll(",", ""))!
          : 0;
      int principal = 0;
      if (monthlyInvestment >= 500) {
        principal = monthlyInvestment;
      } else {
        principal = 500;
      }
      final result =
          NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(principal.roundToDouble());
      return result;
    }
    // }
  }

  String investedAmount(int type, InvestmentOption option) {
    /* if (type == 0) {
      if (option == InvestmentOption.knowInvestmentAmount) {
        int monthlyInvestment = isNotEmptyCondition(monthlyInvestmentController.text)
            ? int.tryParse(monthlyInvestmentController.text.replaceAll(",", ""))!
            : 0;
        int principal = 0;
        if (monthlyInvestment >= 500) {
          principal = monthlyInvestment;
        } else {
          principal = 500;
        }
        int numberOfPayments = 12 *
            int.parse(isNotEmptyCondition(timePeriodInvestmentController.text)
                ? timePeriodInvestmentController.text
                : "1");
        int maturityAmount = principal * numberOfPayments;
        final result =
            NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(maturityAmount.roundToDouble());
        return result;
      } else {
        int targetMaturityAmount = isNotEmptyCondition(targetInvestmentController.text)
            ? int.tryParse(targetInvestmentController.text.replaceAll(",", ""))!
            : 0;
        int targetResult = 0;
        if (targetMaturityAmount >= 500) {
          targetResult = targetMaturityAmount;
        } else {
          targetResult = 500;
        }

        double rateOfInterest = (((double.tryParse(isNotEmptyCondition(rateInvestmentController.text)
                    ? rateInvestmentController.text
                    : "1")! /
                12)) /
            100);
        int numberOfPayments = 12 *
            int.parse(isNotEmptyCondition(timePeriodInvestmentController.text)
                ? timePeriodInvestmentController.text
                : "1");

        double principal;
        principal = targetResult /
            (((pow(1 + rateOfInterest, numberOfPayments) - 1) / rateOfInterest) * (1 + rateOfInterest));
        final result =
            NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(principal.roundToDouble());
        return result;
      }
    } else {*/
    if (option == InvestmentOption.knowInvestmentAmount) {
      int monthlyInvestment = isNotEmptyCondition(totalInvestmentController.text)
          ? int.tryParse(totalInvestmentController.text.replaceAll(",", ""))!
          : 0;
      int principal = 0;
      if (monthlyInvestment >= 500) {
        principal = monthlyInvestment;
      } else {
        principal = 500;
      }
      final result = NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(principal);

      return result;
    } else {
      int targetInvestment = isNotEmptyCondition(targetInvestmentController.text)
          ? int.tryParse(targetInvestmentController.text.replaceAll(",", ""))!
          : 0;
      int targetResult = 0;
      if (targetInvestment >= 500) {
        targetResult = targetInvestment;
      } else {
        targetResult = 500;
      }
      double rate = double.tryParse(
              isNotEmptyCondition(rateInvestmentController.text) ? rateInvestmentController.text : "1") ??
          0;
      int years = int.tryParse(isNotEmptyCondition(timePeriodInvestmentController.text)
              ? timePeriodInvestmentController.text
              : "1") ??
          0;
      double n = 1; // Compounded semi-annually
      double principal;
      principal = targetResult / (pow(1 + (rate / (n * 100)), n * years));
      String result =
          NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(principal.roundToDouble());
      return result;
    }
    // }
  }

  String estimatedReturnsAmount(int type, InvestmentOption option) {
    /* if (type == 0) {
      if (option == InvestmentOption.knowInvestmentAmount) {
        num total = num.parse(calculateFormula(type, option).replaceAll(",", ""));
        int numberOfPayments = 12 * int.parse(isNotEmptyCondition(timePeriodInvestmentController.text) ? timePeriodInvestmentController.text : "1");
        int monthlyInvestment = isNotEmptyCondition(monthlyInvestmentController.text)
            ? int.tryParse(monthlyInvestmentController.text.replaceAll(",", ""))!
            : 0;
        int principal = 0;
        if (monthlyInvestment >= 500) {
          principal = monthlyInvestment;
        } else {
          principal = 500;
        }
        num investedMoney = numberOfPayments * principal;
        num returns = total - investedMoney;
        String result =
            NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(returns.roundToDouble());
        return result;
      } else {
        int numberOfPayments = 12 * int.parse(isNotEmptyCondition(timePeriodInvestmentController.text) ? timePeriodInvestmentController.text : "1") * (int.parse(rateInvestmentController.text));
        double monthlyRate = ((double.parse(isNotEmptyCondition(rateInvestmentController.text) ? rateInvestmentController.text : "1") / 12) / 100).abs();
        int monthlyInvestment = isNotEmptyCondition(investedAmount(type, option)) ? int.tryParse(investedAmount(type, option).replaceAll(",", ""))! : 0;

        // Calculate Total Value
        double totalValue = monthlyInvestment * ((pow(1 + monthlyRate, numberOfPayments) - 1) / monthlyRate);

        // Calculate Total Investment
        num totalInvestment = monthlyInvestment * numberOfPayments;
        double totalGain = totalValue - totalInvestment;

        // Calculate Total Gain

        String result =
            NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(totalGain.roundToDouble());
        return result;
      }
    }
    else {*/
    if (option == InvestmentOption.knowInvestmentAmount) {
      num total = num.parse(calculateFormula(type, option).replaceAll(",", ""));
      int monthlyInvestment = isNotEmptyCondition(totalInvestmentController.text)
          ? int.tryParse(totalInvestmentController.text.replaceAll(",", ""))!
          : 0;
      int principal = 0;
      if (monthlyInvestment >= 500) {
        principal = monthlyInvestment;
      } else {
        principal = 500;
      }
      num returns = total - principal;
      String result = NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(returns.roundToDouble());
      return result;
    } else {
      num estimatedReturns = ((num.tryParse(calculateFormula(type, option).replaceAll(",", ""))!) -
          (num.tryParse(investedAmount(type, option).replaceAll(",", ""))!));
      String result =
          NumberFormat.simpleCurrency(decimalDigits: 0, name: "").format(estimatedReturns.roundToDouble());
      return result;
    }
    // }
  }

  void viewFund(String val) {
    String key(val) {
      switch (val) {
        case "Balanced risk":
          return "Balanced mutual funds";
        case "Low risk":
          return "Low risk return funds";
        case "High risk":
          return "High risk - high return";
        case "Very high risk":
          return "High risk - high return";
        default:
          return "";
      }
    }

    MfMethodChannel().searchNativeNavigation(
      type: key(val),
      icon: '',
      isSearchBar: true,
      subTitle: '',
      title: '',
    );
    /*if (Platform.isAndroid) {
      if (kReleaseMode) {
        MfMethodChannel().searchNativeNavigation(type: key(val),
          icon: '',
          isSearchBar: true,
          subTitle: '',
          title: '',);
      }
      else {
        CustomNavigation.push(SearchPage(
          key: ValueKey("mutual_fund_search"),
          type: key(val),
          icon: '',
          isSearchBar: true,
          subTitle: '',
          title: '',
        ));
      }
    }
    else{
      CustomNavigation.push(SearchPage(
        key: ValueKey("mutual_fund_search"),
        type: key(val),
        icon: '',
        isSearchBar: true,
        subTitle: '',
        title: '',
      ));
    }*/
  }
}

enum InvestmentOption { knowInvestmentAmount, knowTargetAmount }
