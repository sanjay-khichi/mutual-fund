import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class PortfolioOneDayDailyResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  PortfolioOneDayDailyResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  PortfolioOneDayDailyResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  dynamic investedAmount;
  dynamic totalInvested;
  dynamic currentValue;
  dynamic xirr;
  dynamic totalUnits;
  dynamic currentNav;
  dynamic avgNav;
  Pnl? pnl;
  String? schemeId;

  Data(
      {this.investedAmount,
      this.currentValue,
      this.totalInvested,
      this.xirr,
      this.totalUnits,
      this.currentNav,
      this.avgNav,
      this.pnl,
      this.schemeId});

  Data.fromJson(Map<String, dynamic> json) {
    investedAmount = json['invested_amount'];
    currentValue = json['current_value'];
    totalInvested = json['invested_amount'];
    xirr = json['xirr'];
    totalUnits = json['total_units'];
    currentNav = json['current_nav'];
    avgNav = json['avg_nav'];
    pnl = json['pnl'] != null ? Pnl.fromJson(json['pnl']) : null;
    schemeId = json['scheme_id'];
  }
}

class Pnl {
  Total? total;
  Daily? daily;

  Pnl({this.total, this.daily});

  Pnl.fromJson(Map<String, dynamic> json) {
    total = json['total'] != null ? Total.fromJson(json['total']) : null;
    daily = json['daily'] != null ? Daily.fromJson(json['daily']) : null;
  }
}

class Total {
  dynamic value;
  dynamic absoluteReturn;

  Total({this.value, this.absoluteReturn});

  Total.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    absoluteReturn = json['absolute_return'];
  }
}

class Daily {
  dynamic value;
  dynamic absoluteReturn;

  Daily({this.value, this.absoluteReturn});

  Daily.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    absoluteReturn = json['absolute_return'];
  }
}
