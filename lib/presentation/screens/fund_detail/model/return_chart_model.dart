import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class FundReturnChartResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  List<Data>? data;

  FundReturnChartResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  FundReturnChartResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }
}



class Data {
  Returns? returns;
  Riskometer? riskometer;

  Data({this.returns, this.riskometer});

  Data.fromJson(Map<String, dynamic> json) {
    returns = json['returns'] != null ? Returns.fromJson(json['returns']) : null;
    riskometer = json['riskometer'] != null ? Riskometer.fromJson(json['riskometer']) : null;
  }
}

class Returns {
  FundReturns? fundReturns;
  FundReturns? xirr;
  FundReturns? cagr;

  Returns({this.fundReturns, this.xirr, this.cagr});

  Returns.fromJson(Map<String, dynamic> json) {
    fundReturns = json['fund_returns'] != null ? FundReturns.fromJson(json['fund_returns']) : null;
    xirr = json['xirr'] != null ? FundReturns.fromJson(json['xirr']) : null;
    cagr = json['cagr'] != null ? FundReturns.fromJson(json['cagr']) : null;
  }
}

class FundReturns {
  OneYear? oneYear;
  ThreeYear? threeYear;
  FiveYear? fiveYear;
  All? all;

  FundReturns({this.oneYear, this.threeYear, this.fiveYear, this.all});

  FundReturns.fromJson(Map<String, dynamic> json) {
    oneYear = json['1y'] != null ? OneYear.fromJson(json['1y']) : null;
    threeYear = json['3y'] != null ? ThreeYear.fromJson(json['3y']) : null;
    fiveYear = json['5y'] != null ? FiveYear.fromJson(json['5y']) : null;
    all = json['all'] != null ? All.fromJson(json['all']) : null;
  }
}

class OneYear {
  String? unit;
  double? value;

  OneYear({this.unit, this.value});

  OneYear.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}

class ThreeYear {
  String? unit;
  double? value;

  ThreeYear({this.unit, this.value});

  ThreeYear.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}

class FiveYear {
  String? unit;
  double? value;

  FiveYear({this.unit, this.value});

  FiveYear.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}

class All {
  String? unit;
  double? value;

  All({this.unit, this.value});

  All.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}

class Riskometer {
  CmotsValue? cmotsValue;
  CmotsValue? displayText;

  Riskometer({this.cmotsValue, this.displayText});

  Riskometer.fromJson(Map<String, dynamic> json) {
    cmotsValue = json['cmots_value'] != null ? CmotsValue.fromJson(json['cmots_value']) : null;
    displayText = json['display_text'] != null ? CmotsValue.fromJson(json['display_text']) : null;
  }
}

class CmotsValue {
  String? unit;
  String? value;

  CmotsValue({this.unit, this.value});

  CmotsValue.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}
