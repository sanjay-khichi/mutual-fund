import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class InstrumentsResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  List<Data>? data;

  InstrumentsResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  InstrumentsResponse.fromJson(Map<String, dynamic> json) {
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
  HoldingName? holdingName;
  Percentage? percentage;

  Data({this.holdingName, this.percentage});

  Data.fromJson(Map<String, dynamic> json) {
    holdingName = json['holding_name'] != null ? HoldingName.fromJson(json['holding_name']) : null;
    percentage = json['percentage'] != null ? Percentage.fromJson(json['percentage']) : null;
  }
}

class HoldingName {
  String? unit;
  dynamic value;

  HoldingName({this.unit, this.value});

  HoldingName.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}

class Percentage {
  String? unit;
  dynamic value;

  Percentage({this.unit, this.value});

  Percentage.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}
