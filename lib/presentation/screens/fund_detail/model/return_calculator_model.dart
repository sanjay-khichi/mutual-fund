import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class ReturnCalculatorResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  ReturnCalculatorResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  ReturnCalculatorResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  InvestedAmount? investedAmount;
  ReturnedAmount? returnedAmount;
  ReturnedAmount? returnInPercentage;

  Data({this.investedAmount, this.returnedAmount, this.returnInPercentage});

  Data.fromJson(Map<String, dynamic> json) {
    investedAmount =
        json['invested_amount'] != null ? InvestedAmount.fromJson(json['invested_amount']) : null;
    returnedAmount =
        json['returned_amount'] != null ? ReturnedAmount.fromJson(json['returned_amount']) : null;
    returnInPercentage =
        json['return_in_percentage'] != null ? ReturnedAmount.fromJson(json['return_in_percentage']) : null;
  }
}

class InvestedAmount {
  String? unit;
  int? value;

  InvestedAmount({this.unit, this.value});

  InvestedAmount.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}

class ReturnedAmount {
  String? unit;
  double? value;

  ReturnedAmount({this.unit, this.value});

  ReturnedAmount.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}
