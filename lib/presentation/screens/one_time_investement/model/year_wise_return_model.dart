import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class YearWiseReturnModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  YearData? data;

  YearWiseReturnModel({this.message, this.status, this.type, this.errorStatus, this.data});

  YearWiseReturnModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? YearData.fromJson(json['data']) : null;
  }
}



class YearData {
  double? y1Return;
  double? y3Return;
  double? y5Return;
  double? y10Return;

  YearData({this.y1Return, this.y3Return, this.y5Return, this.y10Return});

  YearData.fromJson(Map<String, dynamic> json) {
    y1Return = double.tryParse(json['Y1Return'].toString());
    y3Return = double.tryParse(json['Y3Return'].toString());
    y5Return = double.tryParse(json['Y5Return'].toString());
    y10Return = double.tryParse(json['Y10Return'].toString());
  }
}
