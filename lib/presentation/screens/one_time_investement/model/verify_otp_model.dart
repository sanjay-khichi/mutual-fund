import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class VerifyOtpModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  VerifyOtpModel({this.message, this.status, this.type, this.errorStatus, this.data});

  VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }


}



class Data {
  String? orderId;
  String? orderNumber;
  String? orderStatus;
  String? statusMessage;

  Data({this.orderId, this.orderNumber, this.orderStatus, this.statusMessage});

  Data.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    orderNumber = json['order_number'];
    orderStatus = json['order_status'];
    statusMessage = json['status_message'];
  }


}
