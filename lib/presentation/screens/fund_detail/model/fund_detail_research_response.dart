import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class FundDetailResearchResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  FundDetailResearchResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  FundDetailResearchResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  Equity? equity;
  Equity? debt;
  Equity? others;

  Data({this.equity, this.debt, this.others});

  Data.fromJson(Map<String, dynamic> json) {
    equity = json['equity'] != null ? Equity.fromJson(json['equity']) : null;
    debt = json['debt'] != null ? Equity.fromJson(json['debt']) : null;
    others = json['others'] != null ? Equity.fromJson(json['others']) : null;
  }
}

class Equity {
  String? unit;
  dynamic value;

  Equity({this.unit, this.value});

  Equity.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}
