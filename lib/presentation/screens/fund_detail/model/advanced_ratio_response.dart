import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class AdvanceRatioResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  AdvanceRatioResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  AdvanceRatioResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  double? alpha;
  double? beta;
  double? standardDeviation;
  double? sharpeRatio;
  double? treynorRatio;
  double? rsquareRatio;
  double? ptRatio;

  Data(
      {this.alpha,
      this.beta,
      this.standardDeviation,
      this.sharpeRatio,
      this.treynorRatio,
      this.rsquareRatio,
      this.ptRatio});

  Data.fromJson(Map<String, dynamic> json) {
    alpha = json['alpha'];
    beta = json['beta'];
    standardDeviation = json['standard_deviation'];
    sharpeRatio = json['sharpe_ratio'];
    treynorRatio = json['treynor_ratio'];
    rsquareRatio = json['rsquare_ratio'];
    ptRatio = json['pt_ratio'];
  }
}
